import { api } from './apiClient.js';

export function formatCurrency(amount) {
    const num = Number(amount || 0);
    return `₹${num.toFixed(2)}`;
}

export function getFoodImage(item, outletCode = '') {
    if (item?.imageUrl) return item.imageUrl;
    const text = `${item?.name || ''} ${item?.categoryName || ''} ${outletCode}`.toLowerCase();
    if (text.includes('pizza') || text.includes('garlic bread') || text.includes('dominos') || text.includes('la_pinoz')) {
        return '/assets/img/foods/pizza.svg';
    }
    if (text.includes('waffle') || text.includes('pancake') || text.includes('belgian')) {
        return '/assets/img/foods/waffle.svg';
    }
    if (text.includes('chai') || text.includes('tea') || text.includes('maggi') || text.includes('bun')) {
        return '/assets/img/foods/chai.svg';
    }
    if (text.includes('coffee') || text.includes('latte') || text.includes('cappuccino') || text.includes('frappuccino') || text.includes('americano') || text.includes('macchiato') || text.includes('starbucks')) {
        return '/assets/img/foods/coffee.svg';
    }
    if (text.includes('ice cream') || text.includes('scoop') || text.includes('sundae') || text.includes('mcflurry') || text.includes('choco bar') || text.includes('shake') || text.includes('lassi') || text.includes('amul')) {
        return '/assets/img/foods/icecream.svg';
    }
    if (text.includes('bucket') || text.includes('wings') || text.includes('popcorn') || text.includes('strips') || text.includes('fried chicken') || text.includes('nuggets') || text.includes('kfc')) {
        return '/assets/img/foods/chicken.svg';
    }
    if (text.includes('burger') || text.includes('whopper') || text.includes('maharaja') || text.includes('taco') || text.includes('fries') || text.includes('mcdonald')) {
        return '/assets/img/foods/burger.svg';
    }
    return '/assets/img/foods/indian.svg';
}

export function escapeHtml(str) {
    if (str === null || str === undefined) return '';
    return String(str)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;');
}

export function showToast(message, type = 'success') {
    let container = document.querySelector('.uc-toast-container');
    if (!container) {
        container = document.createElement('div');
        container.className = 'uc-toast-container';
        document.body.appendChild(container);
    }

    const bgClass = type === 'error'
        ? 'text-bg-danger'
        : type === 'warning'
            ? 'text-bg-warning'
            : 'text-bg-dark';

    const toastEl = document.createElement('div');
    toastEl.className = `toast align-items-center ${bgClass} border-0 show`;
    toastEl.setAttribute('role', 'alert');
    toastEl.innerHTML = `
        <div class="d-flex">
            <div class="toast-body">${escapeHtml(message)}</div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" aria-label="Close"></button>
        </div>
    `;
    toastEl.querySelector('.btn-close').addEventListener('click', () => toastEl.remove());
    container.appendChild(toastEl);
    setTimeout(() => toastEl.remove(), 3500);
}

export async function getCurrentUser() {
    try {
        return await api.get('/auth/me');
    } catch {
        return null;
    }
}

export function getPortalHome(user) {
    const roles = user?.roles || [];
    if (roles.includes('ROLE_ADMIN')) return '/admin/dashboard.html';
    if (roles.includes('ROLE_STAFF')) return '/staff/queue.html';
    return '/student/menu.html';
}

export async function requireRole(allowedRoles, loginUrl = '/login.html') {
    const user = await getCurrentUser();
    if (!user) {
        window.location.href = loginUrl;
        return null;
    }
    const roles = user.roles || [];
    const hasRole = allowedRoles.some((r) => roles.includes(r));
    if (!hasRole) {
        window.location.href = getPortalHome(user);
        return null;
    }
    return user;
}

export async function logout(redirectUrl = '/login.html') {
    try {
        await api.post('/auth/logout', {});
    } catch {
        // ignore
    }
    window.location.href = redirectUrl;
}

export function bindLogoutButton(selector = '#logoutBtn', redirectUrl = '/login.html') {
    const btn = document.querySelector(selector);
    if (btn) {
        btn.addEventListener('click', (e) => {
            e.preventDefault();
            logout(redirectUrl);
        });
    }
}
