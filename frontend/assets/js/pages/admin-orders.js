import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, requireRole } from '../auth.js';

async function init() {
    const user = await requireRole(['ROLE_ADMIN']);
    if (!user) return;
    bindLogoutButton();
    document.getElementById('statusFilter').addEventListener('change', loadOrders);
    await loadOrders();
}

async function loadOrders() {
    const status = document.getElementById('statusFilter').value;
    const params = new URLSearchParams({ size: '50' });
    if (status) params.set('status', status);

    const tbody = document.getElementById('ordersBody');
    const page = await api.get(`/admin/orders?${params.toString()}`);
    const orders = page?.content || [];

    if (orders.length === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center text-muted py-4">No orders found.</td></tr>';
        return;
    }

    tbody.innerHTML = orders.map((o) => `
        <tr>
            <td class="fw-semibold">${escapeHtml(o.orderNumber)}</td>
            <td>
                <div>${escapeHtml(o.customerName)}</div>
                <div class="small text-muted">${escapeHtml(o.customerEmail)}</div>
            </td>
            <td class="small">${escapeHtml(o.pickupTimeSlot)}</td>
            <td><span class="uc-status-badge status-${o.status}">${o.status.replaceAll('_', ' ')}</span></td>
            <td class="small">${o.payment ? `${o.payment.paymentMethod} (${o.payment.paymentStatus})` : '—'}</td>
            <td class="text-end fw-bold">${formatCurrency(o.totalAmount)}</td>
        </tr>
    `).join('');
}

init();
