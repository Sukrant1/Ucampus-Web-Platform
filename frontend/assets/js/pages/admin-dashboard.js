import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, requireRole } from '../auth.js';

async function init() {
    const user = await requireRole(['ROLE_ADMIN']);
    if (!user) return;
    bindLogoutButton();
    document.getElementById('reportDays').addEventListener('change', loadSalesReport);
    await Promise.all([loadDashboard(), loadSalesReport()]);
}

async function loadDashboard() {
    const d = await api.get('/admin/dashboard');
    document.getElementById('kpiGrid').innerHTML = `
        <div class="col-sm-6 col-lg-3">
            <div class="uc-card p-3">
                <div class="small text-muted">Total Revenue</div>
                <div class="uc-kpi-value">${formatCurrency(d.totalRevenue)}</div>
                <div class="small text-success">Today: ${formatCurrency(d.todayRevenue)}</div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="uc-card p-3">
                <div class="small text-muted">Active / Pending Orders</div>
                <div class="uc-kpi-value">${d.activeOrders}</div>
                <div class="small text-muted">Pending: ${d.pendingOrders} • Completed: ${d.completedOrders}</div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="uc-card p-3">
                <div class="small text-muted">Available Menu Items</div>
                <div class="uc-kpi-value">${d.availableMenuItems}</div>
                <div class="small text-muted">Total Orders: ${d.totalOrders}</div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="uc-card p-3">
                <div class="small text-muted">Registered Students</div>
                <div class="uc-kpi-value">${d.totalStudents}</div>
                <div class="small text-muted" id="periodRevText">7-day rev: ...</div>
            </div>
        </div>
    `;

    const topEl = document.getElementById('topItemsContainer');
    if (!d.topSellingItems || d.topSellingItems.length === 0) {
        topEl.innerHTML = '<div class="text-muted">No completed orders yet.</div>';
    } else {
        topEl.innerHTML = d.topSellingItems.map((item) => `
            <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                <div>
                    <div class="fw-semibold text-dark">${escapeHtml(item.itemName)}</div>
                    <div class="small text-muted">${item.totalQuantity} sold</div>
                </div>
                <span class="fw-bold text-dark">${formatCurrency(item.totalRevenue)}</span>
            </div>
        `).join('');
    }

    const recentBody = document.getElementById('recentOrdersBody');
    if (!d.recentOrders || d.recentOrders.length === 0) {
        recentBody.innerHTML = '<tr><td colspan="4" class="text-center text-muted py-3">No orders yet.</td></tr>';
    } else {
        recentBody.innerHTML = d.recentOrders.map((o) => `
            <tr>
                <td class="fw-semibold">${escapeHtml(o.orderNumber)}</td>
                <td>${escapeHtml(o.customerName)}</td>
                <td><span class="uc-status-badge status-${o.status}">${o.status.replaceAll('_', ' ')}</span></td>
                <td class="text-end fw-bold">${formatCurrency(o.totalAmount)}</td>
            </tr>
        `).join('');
    }
}

async function loadSalesReport() {
    const days = document.getElementById('reportDays').value;
    try {
        const report = await api.get(`/admin/reports/sales?days=${days}`);
        const el = document.getElementById('periodRevText');
        if (el) {
            el.textContent = `${days}-day rev: ${formatCurrency(report.revenue)}`;
        }
    } catch {
        // ignore
    }
}

init();
