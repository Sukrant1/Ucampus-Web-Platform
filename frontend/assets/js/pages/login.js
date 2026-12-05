import { api } from '../apiClient.js';
import { getCurrentUser, getPortalHome } from '../auth.js';

async function checkExistingSession() {
    const user = await getCurrentUser();
    if (user) {
        window.location.href = getPortalHome(user);
    }
}

document.getElementById('loginForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const errorEl = document.getElementById('errorAlert');
    const submitBtn = document.getElementById('submitBtn');
    errorEl.classList.add('d-none');

    const email = document.getElementById('email').value.trim();
    const password = document.getElementById('password').value;

    submitBtn.disabled = true;
    submitBtn.textContent = 'Signing in...';
    try {
        const user = await api.post('/auth/login', { email, password });
        window.location.href = getPortalHome(user);
    } catch (err) {
        errorEl.textContent = err.message || 'Invalid credentials';
        errorEl.classList.remove('d-none');
    } finally {
        submitBtn.disabled = false;
        submitBtn.textContent = 'Sign In';
    }
});

checkExistingSession();
