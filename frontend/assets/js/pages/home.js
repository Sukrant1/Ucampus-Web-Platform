import { api } from '../apiClient.js';
import { escapeHtml, formatCurrency, getCurrentUser, getFoodImage, getPortalHome } from '../auth.js';

const params = new URLSearchParams(window.location.search);
const outletId = params.get('outletId');

let allOutlets = [];
let selectedCategoryId = null;
let searchQuery = '';
let vegOnly = false;

async function initNav() {
    const user = await getCurrentUser();
    if (user) {
        const navActions = document.getElementById('navActions');
        navActions.innerHTML = `
            <span class="small text-muted d-none d-sm-inline">Hi, ${escapeHtml(user.fullName)}</span>
            <a href="${getPortalHome(user)}" class="btn btn-uc-primary btn-sm px-3">Go to Portal</a>
        `;
        const sub = document.getElementById('homeSubtitle');
        if (sub) {
            sub.textContent = `Welcome, ${user.fullName} - choose an outlet to start ordering`;
        }
    }
}

function formatTime(t) {
    return t ? String(t).slice(0, 5) : '';
}

function renderOutlets(list, showAllMatched = false) {
    const grid = document.getElementById('outletsGrid');
    if (!list || list.length === 0) {
        grid.innerHTML = '<div class="text-center py-5 text-muted">No outlets found.</div>';
        return;
    }

    grid.innerHTML = list.map((o) => {
        const previewList = showAllMatched ? (o.previewItems || []) : (o.previewItems || []).slice(0, 3);
        const itemsHtml = previewList.map((item) => {
            const vegDot = item.vegetarian
                ? '<span class="uc-veg-dot" title="Vegetarian"></span>'
                : '<span class="uc-nonveg-dot" title="Non-Vegetarian"></span>';
            return `
                <div class="col-md-4">
                    <div class="uc-card uc-dish-card h-100 d-flex flex-column overflow-hidden">
                        <img src="${escapeHtml(getFoodImage(item, o.code))}" onerror="this.onerror=null;this.src='/assets/img/foods/pizza.svg';" class="uc-menu-img w-100" alt="${escapeHtml(item.name)}">
                        <div class="p-3 d-flex flex-column flex-grow-1">
                            <div class="d-flex align-items-start gap-2 mb-1">
                                <span class="mt-1">${vegDot}</span>
                                <h4 class="h6 fw-bold mb-0">${escapeHtml(item.name)}</h4>
                            </div>
                            <p class="text-muted small mb-3 flex-grow-1">${escapeHtml(item.description || '')}</p>
                            <div class="d-flex justify-content-between align-items-center pt-2 border-top">
                                <span class="fw-bold">${formatCurrency(item.price)}</span>
                                <a href="/login.html" class="btn btn-uc-primary btn-sm px-3">Order</a>
                            </div>
                        </div>
                    </div>
                </div>
            `;
        }).join('');

        return `
            <div class="uc-outlet-section">
                <div class="mb-3">
                    <a href="/index.html?outletId=${o.id}" class="text-decoration-none text-dark uc-brand-card">
                        <div class="uc-brand-logo-box">
                            <img src="/assets/img/logos/${escapeHtml(o.code)}.svg" alt="${escapeHtml(o.name)} logo">
                        </div>
                        <div class="min-w-0">
                            <div class="d-flex align-items-center gap-2">
                                <h3 class="h5 fw-bold mb-0">${escapeHtml(o.name)}</h3>
                                <span class="badge rounded-pill text-bg-light border text-dark">${o.itemCount} items</span>
                            </div>
                            <div class="small text-muted">${escapeHtml(o.location)} • ${formatTime(o.openingTime)} – ${formatTime(o.closingTime)}</div>
                            <div class="small fw-bold mt-1" style="color: var(--uc-primary-dark);">Open Menu →</div>
                        </div>
                    </a>
                </div>
                <div class="row g-3">${itemsHtml}</div>
            </div>
        `;
    }).join('');
}

async function initOutletsDirectory() {
    allOutlets = await api.get('/outlets');
    renderOutlets(allOutlets);

    let searchTimer = null;
    document.getElementById('outletSearchInput').addEventListener('input', (e) => {
        clearTimeout(searchTimer);
        const raw = e.target.value.trim();
        searchTimer = setTimeout(() => handleDirectorySearch(raw), 180);
    });
}

async function handleDirectorySearch(raw) {
    if (!raw) {
        renderOutlets(allOutlets);
        return;
    }
    const qLower = raw.toLowerCase();
    const results = await Promise.all(allOutlets.map(async (o) => {
        const outletMatches = o.name.toLowerCase().includes(qLower) || o.location.toLowerCase().includes(qLower);
        if (outletMatches) {
            return o;
        }
        try {
            const page = await api.get(`/menu?outletId=${o.id}&search=${encodeURIComponent(raw)}&availableOnly=true&size=12`);
            const items = page?.content || [];
            return items.length > 0 ? { ...o, previewItems: items } : null;
        } catch {
            return null;
        }
    }));

    const filtered = results.filter(Boolean);
    if (filtered.length === 0) {
        document.getElementById('outletsGrid').innerHTML =
            `<div class="text-center py-5 text-muted">No outlets or dishes found for "${escapeHtml(raw)}".</div>`;
        return;
    }
    renderOutlets(filtered, true);
}

function renderDishCard(item) {
    const vegDot = item.vegetarian
        ? '<span class="uc-veg-dot" title="Vegetarian"></span>'
        : '<span class="uc-nonveg-dot" title="Non-Vegetarian"></span>';
    const badges = [
        item.featured ? '<span class="badge text-bg-warning">Featured</span>' : '',
        item.special ? '<span class="badge text-bg-success">Special</span>' : ''
    ].filter(Boolean).join(' ');

    return `
        <div class="col-sm-6 col-lg-4 col-xl-3">
            <div class="uc-card uc-dish-card h-100 d-flex flex-column overflow-hidden">
                <img src="${escapeHtml(getFoodImage(item))}" onerror="this.onerror=null;this.src='/assets/img/foods/pizza.svg';" class="uc-menu-img w-100" alt="${escapeHtml(item.name)}">
                <div class="p-3 d-flex flex-column flex-grow-1">
                    <div class="d-flex align-items-start gap-2 mb-1">
                        <span class="mt-1">${vegDot}</span>
                        <h3 class="h6 fw-bold mb-0">${escapeHtml(item.name)}</h3>
                    </div>
                    <div class="small text-muted mb-2">${escapeHtml(item.categoryName)}</div>
                    <p class="text-muted small mb-3 flex-grow-1">${escapeHtml(item.description || '')}</p>
                    <div class="d-flex flex-wrap gap-1 mb-2">${badges}</div>
                    <div class="d-flex justify-content-between align-items-center pt-2 border-top">
                        <span class="fw-bold">${formatCurrency(item.price)}</span>
                        <a href="/login.html" class="btn btn-uc-outline btn-sm">Sign in to Order</a>
                    </div>
                </div>
            </div>
        </div>
    `;
}

async function loadCategories() {
    const pillsEl = document.getElementById('categoryPills');
    const categories = await api.get(`/categories?outletId=${outletId}`);
    pillsEl.innerHTML = [
        `<button class="uc-pill-filter active" data-cat="">All</button>`,
        ...categories.map((c) => `<button class="uc-pill-filter" data-cat="${c.id}">${escapeHtml(c.name)}</button>`)
    ].join('');

    pillsEl.querySelectorAll('button').forEach((btn) => {
        btn.addEventListener('click', () => {
            pillsEl.querySelectorAll('button').forEach((b) => b.classList.remove('active'));
            btn.classList.add('active');
            selectedCategoryId = btn.dataset.cat || null;
            loadMenu();
        });
    });
}

async function loadMenu() {
    const grid = document.getElementById('menuGrid');
    const q = new URLSearchParams({ outletId, size: '50', availableOnly: 'true' });
    if (selectedCategoryId) q.set('categoryId', selectedCategoryId);
    if (searchQuery) q.set('search', searchQuery);
    if (vegOnly) q.set('vegetarian', 'true');

    const page = await api.get(`/menu?${q.toString()}`);
    const items = page?.content || [];
    if (items.length === 0) {
        grid.innerHTML = '<div class="col-12 text-center py-5 text-muted">No dishes match your filter.</div>';
        return;
    }
    grid.innerHTML = items.map(renderDishCard).join('');
}

async function initOutletMenu() {
    document.getElementById('outletsSection').classList.add('d-none');
    document.getElementById('outletMenuSection').classList.remove('d-none');

    const outlet = await api.get(`/outlets/${outletId}`);
    document.getElementById('outletTitle').textContent = outlet.name;
    document.getElementById('outletMeta').textContent =
        `${outlet.location} • Open ${formatTime(outlet.openingTime)} – ${formatTime(outlet.closingTime)}`;

    let timer = null;
    document.getElementById('searchInput').addEventListener('input', (e) => {
        clearTimeout(timer);
        timer = setTimeout(() => {
            searchQuery = e.target.value.trim();
            loadMenu();
        }, 250);
    });
    document.getElementById('vegOnlySwitch').addEventListener('change', (e) => {
        vegOnly = e.target.checked;
        loadMenu();
    });

    await Promise.all([loadCategories(), loadMenu()]);
}

initNav();
if (outletId) {
    initOutletMenu();
} else {
    initOutletsDirectory();
}
