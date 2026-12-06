import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, requireRole, showToast } from '../auth.js';

let statusFilter = '';
let rejectOrderId = null;
let rejectModal = null;

async function init() {
    const user = await requireRole(['ROLE_STAFF', 'ROLE_ADMIN']);
    if (!user) return;
    document.getElementById('staffName').textContent = user.fullName;
    bindLogoutButton();
    rejectModal = new bootstrap.Modal(document.getElementById('rejectModal'));

    document.getElementById('refreshBtn').addEventListener('click', loadQueue);
    document.getElementById('statusFilters').querySelectorAll('button').forEach((btn) => {
        btn.addEventListener('click', () => {
            document.getElementById('statusFilters').querySelectorAll('button').forEach((b) => b.classList.remove('active'));
            btn.classList.add('active');
            statusFilter = btn.dataset.status || '';
            loadQueue();
        });
    });

    await loadQueue();
    setInterval(loadQueue, 10000);
}

function getActionButtons(order) {
    switch (order.status) {
        case 'PLACED':
            return `
                <button class="btn btn-uc-primary btn-sm action-btn" data-id="${order.id}" data-next="ACCEPTED">Accept</button>
                <button class="btn btn-outline-danger btn-sm reject-btn" data-id="${order.id}">Reject</button>
            `;
        case 'ACCEPTED':
            return `<button class="btn btn-uc-primary btn-sm action-btn" data-id="${order.id}" data-next="PREPARING">Start Preparing</button>`;
        case 'PREPARING':
            return `<button class="btn btn-success btn-sm action-btn" data-id="${order.id}" data-next="READY_FOR_PICKUP">Mark Ready</button>`;
        case 'READY_FOR_PICKUP':
            return `<button class="btn btn-dark btn-sm action-btn" data-id="${order.id}" data-next="COMPLETED">Complete Pickup</button>`;
        default:
            return '';
    }
}

async function loadQueue() {
    const grid = document.getElementById('queueGrid');
    const query = statusFilter ? `?status=${statusFilter}` : '';
    try {
        const orders = await api.get(`/staff/orders${query}`);
        if (!orders || orders.length === 0) {
            grid.innerHTML = '<div class="col-12 text-center py-5 text-muted">No orders in this queue.</div>';
            return;
        }

        grid.innerHTML = orders.map((o) => `
            <div class="col-md-6 col-xl-4">
                <div class="uc-card p-3 p-md-4 h-100 d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <div>
                            <div class="fw-bold">${escapeHtml(o.orderNumber)}</div>
                            <span class="badge text-bg-warning-subtle text-dark border mb-1">${escapeHtml(o.canteenName || 'Outlet')}</span>
                            <div class="small text-muted">${escapeHtml(o.customerName)} (${escapeHtml(o.studentId || o.customerPhone || '')})</div>
                        </div>
                        <span class="uc-status-badge status-${o.status}">${o.status.replaceAll('_', ' ')}</span>
                    </div>
                    <div class="small mb-2"><strong>Pickup:</strong> ${escapeHtml(o.pickupTimeSlot)}</div>
                    <ul class="list-unstyled small mb-3 flex-grow-1">
                        ${o.items.map((i) => `<li>${i.quantity}× ${escapeHtml(i.itemName)}</li>`).join('')}
                    </ul>
                    ${o.specialInstructions ? `<div class="alert alert-warning py-1 px-2 small mb-2">${escapeHtml(o.specialInstructions)}</div>` : ''}
                    <div class="d-flex justify-content-between align-items-center pt-2 border-top">
                        <span class="fw-bold">${formatCurrency(o.totalAmount)}</span>
                        <div class="d-flex gap-2">${getActionButtons(o)}</div>
                    </div>
                </div>
            </div>
        `).join('');

        grid.querySelectorAll('.action-btn').forEach((btn) => {
            btn.addEventListener('click', () => transitionOrder(Number(btn.dataset.id), btn.dataset.next));
        });
        grid.querySelectorAll('.reject-btn').forEach((btn) => {
            btn.addEventListener('click', () => {
                rejectOrderId = Number(btn.dataset.id);
                document.getElementById('rejectReason').value = '';
                rejectModal.show();
            });
        });
    } catch (err) {
        grid.innerHTML = `<div class="col-12 text-center py-5 text-danger">${escapeHtml(err.message)}</div>`;
    }
}

async function transitionOrder(orderId, status, reason = null) {
    try {
        await api.patch(`/staff/orders/${orderId}/status`, { status, reason });
        showToast(`Order updated to ${status.replaceAll('_', ' ')}`);
        await loadQueue();
    } catch (err) {
        showToast(err.message, 'error');
    }
}

document.getElementById('rejectForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const reason = document.getElementById('rejectReason').value.trim();
    if (!reason) return;
    rejectModal.hide();
    await transitionOrder(rejectOrderId, 'REJECTED', reason);
});

init();
