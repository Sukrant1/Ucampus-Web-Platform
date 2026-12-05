import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, requireRole, showToast } from '../auth.js';

let currentAdminId = null;

async function init() {
    const user = await requireRole(['ROLE_ADMIN']);
    if (!user) return;
    currentAdminId = user.id;
    bindLogoutButton();

    let searchTimer = null;
    document.getElementById('searchInput').addEventListener('input', () => {
        clearTimeout(searchTimer);
        searchTimer = setTimeout(loadUsers, 300);
    });
    document.getElementById('roleFilter').addEventListener('change', loadUsers);

    await loadUsers();
}

async function loadUsers() {
    const search = document.getElementById('searchInput').value.trim();
    const role = document.getElementById('roleFilter').value;
    const params = new URLSearchParams({ size: '50' });
    if (search) params.set('search', search);
    if (role) params.set('role', role);

    const tbody = document.getElementById('usersBody');
    const page = await api.get(`/admin/users?${params.toString()}`);
    const users = page?.content || [];

    if (users.length === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center text-muted py-4">No users found.</td></tr>';
        return;
    }

    tbody.innerHTML = users.map((u) => `
        <tr>
            <td class="fw-semibold">${escapeHtml(u.fullName)}</td>
            <td class="small">${escapeHtml(u.email)}</td>
            <td class="small">${escapeHtml(u.studentId || '—')}</td>
            <td class="small">${(u.roles || []).join(', ')}</td>
            <td>
                <span class="badge ${u.active ? 'text-bg-success' : 'text-bg-secondary'}">
                    ${u.active ? 'Active' : 'Inactive'}
                </span>
            </td>
            <td class="text-end">
                <button class="btn btn-uc-outline btn-sm toggle-user-btn"
                        data-id="${u.id}" data-active="${!u.active}"
                        ${u.id === currentAdminId ? 'disabled' : ''}>
                    ${u.active ? 'Deactivate' : 'Activate'}
                </button>
            </td>
        </tr>
    `).join('');

    tbody.querySelectorAll('.toggle-user-btn').forEach((btn) => {
        btn.addEventListener('click', () => toggleUser(Number(btn.dataset.id), btn.dataset.active === 'true'));
    });
}

async function toggleUser(userId, active) {
    try {
        await api.patch(`/admin/users/${userId}/status`, { active });
        showToast(`User ${active ? 'activated' : 'deactivated'}`);
        await loadUsers();
    } catch (err) {
        showToast(err.message, 'error');
    }
}

init();
