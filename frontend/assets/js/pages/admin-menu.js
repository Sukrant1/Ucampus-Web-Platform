import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, requireRole, showToast } from '../auth.js';

let categories = [];
let menuItems = [];
let catModal = null;
let itemModal = null;

async function init() {
    const user = await requireRole(['ROLE_ADMIN']);
    if (!user) return;
    bindLogoutButton();
    catModal = new bootstrap.Modal(document.getElementById('catModal'));
    itemModal = new bootstrap.Modal(document.getElementById('itemModal'));

    document.getElementById('addCatBtn').addEventListener('click', () => {
        document.getElementById('catForm').reset();
        catModal.show();
    });
    document.getElementById('addItemBtn').addEventListener('click', () => openItemModal(null));

    await loadAll();
}

async function loadAll() {
    categories = await api.get('/admin/categories');
    const page = await api.get('/admin/menu?size=100');
    menuItems = page?.content || [];
    renderCategories();
    renderMenuItems();
}

function renderCategories() {
    const el = document.getElementById('categoriesList');
    el.innerHTML = categories.map((c) => `
        <span class="badge text-bg-light border text-dark d-inline-flex align-items-center gap-2 px-3 py-2">
            <span>${escapeHtml(c.name)}</span>
            <button class="btn-close btn-close-sm del-cat-btn" data-id="${c.id}" style="font-size: 0.6rem;" aria-label="Delete"></button>
        </span>
    `).join('');

    el.querySelectorAll('.del-cat-btn').forEach((btn) => {
        btn.addEventListener('click', () => deleteCategory(Number(btn.dataset.id)));
    });

    const select = document.getElementById('itemCategory');
    select.innerHTML = categories.map((c) => `<option value="${c.id}">${escapeHtml(c.name)}</option>`).join('');
}

function renderMenuItems() {
    const tbody = document.getElementById('menuTableBody');
    if (menuItems.length === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center text-muted py-4">No dishes yet.</td></tr>';
        return;
    }

    tbody.innerHTML = menuItems.map((m) => `
        <tr>
            <td>
                <div class="fw-semibold">${escapeHtml(m.name)}</div>
                <div class="small text-muted">${m.vegetarian ? 'Veg' : 'Non-Veg'}</div>
            </td>
            <td>${escapeHtml(m.categoryName)}</td>
            <td class="fw-semibold">${formatCurrency(m.price)}</td>
            <td>${m.stockQuantity !== null ? m.stockQuantity : 'Unlimited'}</td>
            <td>
                <div class="form-check form-switch mb-0">
                    <input class="form-check-input avail-toggle" type="checkbox" data-id="${m.id}" ${m.available ? 'checked' : ''}>
                </div>
            </td>
            <td class="text-end">
                <button class="btn btn-uc-outline btn-sm edit-item-btn" data-id="${m.id}">Edit</button>
                <button class="btn btn-outline-danger btn-sm del-item-btn" data-id="${m.id}">Delete</button>
            </td>
        </tr>
    `).join('');

    tbody.querySelectorAll('.avail-toggle').forEach((chk) => {
        chk.addEventListener('change', () => toggleAvailability(Number(chk.dataset.id), chk.checked));
    });
    tbody.querySelectorAll('.edit-item-btn').forEach((btn) => {
        btn.addEventListener('click', () => {
            const found = menuItems.find((i) => i.id === Number(btn.dataset.id));
            openItemModal(found);
        });
    });
    tbody.querySelectorAll('.del-item-btn').forEach((btn) => {
        btn.addEventListener('click', () => deleteMenuItem(Number(btn.dataset.id)));
    });
}

function openItemModal(item) {
    document.getElementById('itemModalTitle').textContent = item ? 'Edit Dish' : 'New Dish';
    document.getElementById('editItemId').value = item ? item.id : '';
    document.getElementById('itemCategory').value = item ? item.categoryId : (categories[0]?.id || '');
    document.getElementById('itemName').value = item ? item.name : '';
    document.getElementById('itemDesc').value = item ? (item.description || '') : '';
    document.getElementById('itemPrice').value = item ? item.price : '';
    document.getElementById('itemStock').value = item && item.stockQuantity !== null ? item.stockQuantity : '';
    document.getElementById('itemVeg').checked = item ? item.vegetarian : true;
    document.getElementById('itemAvail').checked = item ? item.available : true;
    document.getElementById('itemFeatured').checked = item ? item.featured : false;
    document.getElementById('itemSpecial').checked = item ? item.special : false;
    itemModal.show();
}

document.getElementById('catForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    try {
        await api.post('/admin/categories', {
            name: document.getElementById('catName').value.trim(),
            description: document.getElementById('catDesc').value.trim() || null,
            displayOrder: Number(document.getElementById('catOrder').value || 1),
            active: true
        });
        catModal.hide();
        showToast('Category created');
        await loadAll();
    } catch (err) {
        showToast(err.message, 'error');
    }
});

document.getElementById('itemForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const editId = document.getElementById('editItemId').value;
    const stockVal = document.getElementById('itemStock').value;
    const payload = {
        categoryId: Number(document.getElementById('itemCategory').value),
        name: document.getElementById('itemName').value.trim(),
        description: document.getElementById('itemDesc').value.trim() || null,
        price: Number(document.getElementById('itemPrice').value),
        imageUrl: null,
        vegetarian: document.getElementById('itemVeg').checked,
        available: document.getElementById('itemAvail').checked,
        featured: document.getElementById('itemFeatured').checked,
        special: document.getElementById('itemSpecial').checked,
        stockQuantity: stockVal === '' ? null : Number(stockVal)
    };

    try {
        if (editId) {
            await api.put(`/admin/menu/${editId}`, payload);
            showToast('Dish updated');
        } else {
            await api.post('/admin/menu', payload);
            showToast('Dish created');
        }
        itemModal.hide();
        await loadAll();
    } catch (err) {
        showToast(err.message, 'error');
    }
});

async function toggleAvailability(id, available) {
    try {
        await api.patch(`/admin/menu/${id}/availability`, { available });
        showToast('Availability updated');
    } catch (err) {
        showToast(err.message, 'error');
        await loadAll();
    }
}

async function deleteCategory(id) {
    if (!confirm('Delete this category?')) return;
    try {
        await api.delete(`/admin/categories/${id}`);
        showToast('Category deleted');
        await loadAll();
    } catch (err) {
        showToast(err.message, 'error');
    }
}

async function deleteMenuItem(id) {
    if (!confirm('Delete this dish?')) return;
    try {
        await api.delete(`/admin/menu/${id}`);
        showToast('Dish deleted');
        await loadAll();
    } catch (err) {
        showToast(err.message, 'error');
    }
}

init();
