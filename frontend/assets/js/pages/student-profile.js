import { api } from '../apiClient.js';
import { bindLogoutButton, requireRole, showToast } from '../auth.js';

async function init() {
    const user = await requireRole(['ROLE_STUDENT']);
    if (!user) return;
    bindLogoutButton();

    document.getElementById('email').value = user.email || '';
    document.getElementById('studentId').value = user.studentId || '';
    document.getElementById('fullName').value = user.fullName || '';
    document.getElementById('phone').value = user.phone || '';
}

document.getElementById('profileForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    try {
        await api.put('/users/me', {
            fullName: document.getElementById('fullName').value.trim(),
            phone: document.getElementById('phone').value.trim()
        });
        showToast('Profile updated');
    } catch (err) {
        showToast(err.message, 'error');
    }
});

document.getElementById('passwordForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const newPassword = document.getElementById('newPassword').value;
    const confirmNewPassword = document.getElementById('confirmNewPassword').value;
    if (newPassword !== confirmNewPassword) {
        showToast('New passwords do not match', 'error');
        return;
    }

    try {
        await api.patch('/users/me/password', {
            currentPassword: document.getElementById('currentPassword').value,
            newPassword,
            confirmNewPassword
        });
        e.target.reset();
        showToast('Password updated');
    } catch (err) {
        showToast(err.message, 'error');
    }
});

init();
