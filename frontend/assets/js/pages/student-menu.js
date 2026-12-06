import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, getFoodImage, requireRole, showToast } from '../auth.js';

const params = new URLSearchParams(window.location.search);
const outletId = params.get('outletId');

let allOutlets = [];
let selectedCategoryId = null;
let searchQuery = '';
let vegOnly = false;
let sortMode = 'popular';
let currentPage = 0;
let cartQtyMap = new Map();

async function init() {
    const user = await requireRole(['ROLE_STUDENT']);
    if (!user) return;
    bindLogoutButton();
    await loadCartBadge();

    if (outletId) {
        await initOutletMenu(user);
    } else {
        document.getElementById('welcomeText').textContent = `Welcome, ${user.fullName} - choose an outlet to start ordering`;
        await initOutletsDirectory();
    }
}

function syncCartState(cart) {
    cartQtyMap.clear();
    for (const ci of cart?.items || []) {
        cartQtyMap.set(ci.menuItemId, { cartItemId: ci.id, quantity: ci.quantity });
    }
    document.getElementById('cartBadge').textContent = cart?.totalItems || 0;
}

async function loadCartBadge() {
    try {
        const cart = await api.get('/cart');
        syncCartState(cart);
    } catch {
        // ignore
    }
}

function renderCartControl(item) {
    const outOfStock = item.stockQuantity !== null && item.stockQuantity <= 0;
    const disabled = !item.available || outOfStock;
    const entry = cartQtyMap.get(item.id);
    if (entry && entry.quantity > 0) {
        return `
            <div class="btn-group btn-group-sm" role="group">
                <button type="button" class="btn btn-uc-outline dec-cart-btn" data-id="${item.id}" data-cart-item-id="${entry.cartItemId}" data-qty="${entry.quantity}">−</button>
                <span class="btn btn-uc-primary disabled fw-bold px-2" style="opacity: 1;">+${entry.quantity}</span>
                <button type="button" class="btn btn-uc-outline inc-cart-btn" data-id="${item.id}" ${disabled ? 'disabled' : ''}>+</button>
            </div>
        `;
    }
    return `
        <button type="button" class="btn btn-uc-primary btn-sm px-3 add-cart-btn" data-id="${item.id}" ${disabled ? 'disabled' : ''}>
            ${disabled ? 'Unavailable' : '+ Add'}
        </button>
    `;
}

function bindCartControls(container) {
    container.querySelectorAll('.add-cart-btn, .inc-cart-btn').forEach((btn) => {
        btn.addEventListener('click', () => addToCart(Number(btn.dataset.id), btn, false));
    });
    container.querySelectorAll('.dec-cart-btn').forEach((btn) => {
        btn.addEventListener('click', () => decrementCartItem(
            Number(btn.dataset.id),
            Number(btn.dataset.cartItemId),
            Number(btn.dataset.qty),
            btn
        ));
    });
}

function refreshAllCartSlots() {
    document.querySelectorAll('[data-cart-slot]').forEach((slot) => {
        const id = Number(slot.dataset.cartSlot);
        const item = {
            id,
            available: slot.dataset.available !== 'false',
            stockQuantity: slot.dataset.stock === '' ? null : Number(slot.dataset.stock)
        };
        slot.innerHTML = renderCartControl(item);
        bindCartControls(slot);
    });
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
            const outOfStock = item.stockQuantity !== null && item.stockQuantity <= 0;
            const disabled = !item.available || outOfStock;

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
                                <div data-cart-slot="${item.id}" data-available="${item.available}" data-stock="${item.stockQuantity ?? ''}">
                                    ${renderCartControl(item)}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            `;
        }).join('');

        return `
            <div class="uc-outlet-section">
                <div class="mb-3">
                    <a href="/student/menu.html?outletId=${o.id}" class="text-decoration-none text-dark uc-brand-card">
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

    bindCartControls(grid);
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

async function initOutletMenu() {
    document.getElementById('outletsView').classList.add('d-none');
    document.getElementById('menuView').classList.remove('d-none');

    const outlet = await api.get(`/outlets/${outletId}`);
    document.getElementById('outletTitle').textContent = outlet.name;
    document.getElementById('outletMeta').textContent =
        `${outlet.location} • Open ${formatTime(outlet.openingTime)} – ${formatTime(outlet.closingTime)}`;

    let searchTimer = null;
    document.getElementById('searchInput').addEventListener('input', (e) => {
        clearTimeout(searchTimer);
        searchTimer = setTimeout(() => {
            searchQuery = e.target.value.trim();
            currentPage = 0;
            loadMenu();
        }, 250);
    });
    document.getElementById('sortSelect').addEventListener('change', (e) => {
        sortMode = e.target.value;
        currentPage = 0;
        loadMenu();
    });
    document.getElementById('vegOnlySwitch').addEventListener('change', (e) => {
        vegOnly = e.target.checked;
        currentPage = 0;
        loadMenu();
    });

    await Promise.all([loadCategories(), loadMenu()]);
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
            currentPage = 0;
            loadMenu();
        });
    });
}

async function loadMenu() {
    const grid = document.getElementById('menuGrid');
    const q = new URLSearchParams({
        outletId,
        page: String(currentPage),
        size: '24',
        sort: sortMode
    });
    if (selectedCategoryId) q.set('categoryId', selectedCategoryId);
    if (searchQuery) q.set('search', searchQuery);
    if (vegOnly) q.set('vegetarian', 'true');

    try {
        const page = await api.get(`/menu?${q.toString()}`);
        const items = page?.content || [];
        if (items.length === 0) {
            grid.innerHTML = '<div class="col-12 text-center py-5 text-muted">No dishes found.</div>';
            document.getElementById('paginationBar').innerHTML = '';
            return;
        }

        grid.innerHTML = items.map((item) => {
            const vegDot = item.vegetarian
                ? '<span class="uc-veg-dot" title="Vegetarian"></span>'
                : '<span class="uc-nonveg-dot" title="Non-Vegetarian"></span>';
            const outOfStock = item.stockQuantity !== null && item.stockQuantity <= 0;
            const disabled = !item.available || outOfStock;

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
                            <div class="d-flex justify-content-between align-items-center pt-2 border-top">
                                <span class="fw-bold">${formatCurrency(item.price)}</span>
                                <div data-cart-slot="${item.id}" data-available="${item.available}" data-stock="${item.stockQuantity ?? ''}">
                                    ${renderCartControl(item)}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            `;
        }).join('');

        bindCartControls(grid);

        renderPagination(page);
    } catch (err) {
        grid.innerHTML = `<div class="col-12 text-center py-5 text-danger">${escapeHtml(err.message)}</div>`;
    }
}

async function addToCart(menuItemId, btn, replaceCart) {
    btn.disabled = true;
    try {
        const cart = await api.post('/cart/items', { menuItemId, quantity: 1, replaceCart });
        syncCartState(cart);
        refreshAllCartSlots();
        showToast('Added to cart');
    } catch (err) {
        if (err.status === 409 && !replaceCart && confirm(err.message)) {
            await addToCart(menuItemId, btn, true);
            return;
        }
        showToast(err.message, 'error');
        btn.disabled = false;
    }
}

async function decrementCartItem(menuItemId, cartItemId, currentQty, btn) {
    btn.disabled = true;
    try {
        const cart = currentQty <= 1
            ? await api.delete(`/cart/items/${cartItemId}`)
            : await api.put(`/cart/items/${cartItemId}`, { quantity: currentQty - 1 });
        syncCartState(cart);
        refreshAllCartSlots();
    } catch (err) {
        showToast(err.message, 'error');
        btn.disabled = false;
    }
}

function renderPagination(page) {
    const bar = document.getElementById('paginationBar');
    if (!page || page.totalPages <= 1) {
        bar.innerHTML = '';
        return;
    }
    bar.innerHTML = `
        <button class="btn btn-uc-outline btn-sm" id="prevPage" ${page.first ? 'disabled' : ''}>Prev</button>
        <span class="small text-muted">Page ${page.number + 1} of ${page.totalPages}</span>
        <button class="btn btn-uc-outline btn-sm" id="nextPage" ${page.last ? 'disabled' : ''}>Next</button>
    `;
    document.getElementById('prevPage')?.addEventListener('click', () => { currentPage--; loadMenu(); });
    document.getElementById('nextPage')?.addEventListener('click', () => { currentPage++; loadMenu(); });
}

init();
