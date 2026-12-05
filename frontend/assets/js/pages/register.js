import { api } from '../apiClient.js';
import { getPortalHome } from '../auth.js';

document.getElementById('registerForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const errorEl = document.getElementById('errorAlert');
    const submitBtn = document.getElementById('submitBtn');
    errorEl.classList.add('d-none');

    const payload = {
        fullName: document.getElementById('fullName').value.trim(),
        studentId: document.getElementById('studentId').value.trim(),
        phone: document.getElementById('phone').value.trim(),
        email: document.getElementById('email').value.trim(),
        password: document.getElementById('password').value,
        confirmPassword: document.getElementById('confirmPassword').value
    };

    if (payload.password !== payload.confirmPassword) {
        errorEl.textContent = 'Passwords do not match';
        errorEl.classList.remove('d-none');
        return;
    }

    submitBtn.disabled = true;
    submitBtn.textContent = 'Creating account...';
    try {
        await api.post('/auth/register', payload);
        const user = await api.post('/auth/login', {
            email: payload.email,
            password: payload.password
        });
        window.location.href = getPortalHome(user);
    } catch (err) {
        errorEl.textContent = err.message || 'Registration failed';
        errorEl.classList.remove('d-none');
    } finally {
        submitBtn.disabled = false;
        submitBtn.textContent = 'Create Account';
    }
});
