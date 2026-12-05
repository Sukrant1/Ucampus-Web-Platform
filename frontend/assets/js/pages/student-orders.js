import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, requireRole, showToast } from '../auth.js';

const STEPS = ['PLACED', 'ACCEPTED', 'PREPARING', 'READY_FOR_PICKUP', 'COMPLETED'];

async function init() {
    const user = await requireRole(['ROLE_STUDENT']);
    if (!user) return;
    bindLogoutButton();
    document.getElementById('refreshBtn').addEventListener('click', loadAll);
    await loadAll();
    setInterval(loadAll, 15000);
}

async function loadAll() {
    await Promise.all([loadActiveOrder(), loadOrderHistory()]);
}

async function loadActiveOrder() {
    const section = document.getElementById('activeOrderSection');
    const card = document.getElementById('activeOrderCard');
    try {
        const order = await api.get('/orders/active');
        if (!order) {
            section.classList.add('d-none');
            return;
        }
        section.classList.remove('d-none');
        const stepIdx = STEPS.indexOf(order.status);
        const progressHtml = STEPS.slice(0, 4).map((step, idx) => `
            <div class="col-3 text-center">
                <div class="badge ${idx <= stepIdx ? 'text-bg-success' : 'text-bg-light text-muted'} w-100 py-2">
                    ${step.replaceAll('_', ' ')}
                </div>
            </div>
        `).join('');

        const canCancel = order.status === 'PLACED' || order.status === 'ACCEPTED';
        card.innerHTML = `
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
                <div>
                    <span class="fw-bold fs-5">${escapeHtml(order.orderNumber)}</span>
                    <span class="text-muted small ms-2">Pickup: ${escapeHtml(order.pickupTimeSlot)}</span>
                </div>
                <div class="d-flex align-items-center gap-2">
                    <span class="uc-status-badge status-${order.status}">${order.status.replaceAll('_', ' ')}</span>
                    ${canCancel ? `<button class="btn btn-outline-danger btn-sm" id="cancelActiveBtn" data-id="${order.id}">Cancel Order</button>` : ''}
                </div>
            </div>
            <div class="row g-2 mb-3">${progressHtml}</div>
            <div class="small text-muted">
                ${order.items.map((i) => `${i.quantity}× ${escapeHtml(i.itemName)}`).join(', ')} — <strong>${formatCurrency(order.totalAmount)}</strong>
            </div>
        `;

        document.getElementById('cancelActiveBtn')?.addEventListener('click', () => cancelOrder(order.id));
    } catch {
        section.classList.add('d-none');
    }
}

async function loadOrderHistory() {
    const list = document.getElementById('ordersList');
    try {
        const page = await api.get('/orders?size=20');
        const orders = page?.content || [];
        if (orders.length === 0) {
            list.innerHTML = '<div class="uc-card p-5 text-center text-muted">You have not placed any orders yet.</div>';
            return;
        }

        list.innerHTML = orders.map((o) => `
            <div class="uc-card p-3 p-md-4">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-2">
                    <div>
                        <span class="fw-bold">${escapeHtml(o.orderNumber)}</span>
                        <span class="text-muted small ms-2">${new Date(o.createdAt).toLocaleString()}</span>
                    </div>
                    <span class="uc-status-badge status-${o.status}">${o.status.replaceAll('_', ' ')}</span>
                </div>
                <div class="small text-muted mb-2">
                    ${o.items.map((i) => `${i.quantity}× ${escapeHtml(i.itemName)} (${formatCurrency(i.lineTotal)})`).join(' • ')}
                </div>
                <div class="d-flex flex-wrap justify-content-between align-items-center small pt-2 border-top">
                    <span>
                        Pickup: <strong>${escapeHtml(o.pickupTimeSlot)}</strong>
                        ${o.payment ? ` • Payment: ${o.payment.paymentMethod} (${o.payment.paymentStatus})` : ''}
                    </span>
                    <span class="fw-bold fs-6">${formatCurrency(o.totalAmount)}</span>
                </div>
                ${o.rejectionReason ? `<div class="small text-danger mt-2">Rejected: ${escapeHtml(o.rejectionReason)}</div>` : ''}
                ${o.cancellationReason ? `<div class="small text-danger mt-2">Cancelled: ${escapeHtml(o.cancellationReason)}</div>` : ''}
            </div>
        `).join('');
    } catch (err) {
        list.innerHTML = `<div class="text-danger">${escapeHtml(err.message)}</div>`;
    }
}

async function cancelOrder(orderId) {
    const reason = prompt('Reason for cancellation (optional):') ?? 'Cancelled by student';
    try {
        await api.patch(`/orders/${orderId}/cancel`, { reason });
        showToast('Order cancelled');
        await loadAll();
    } catch (err) {
        showToast(err.message, 'error');
    }
}

init();
