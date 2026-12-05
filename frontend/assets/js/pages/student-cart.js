import { api } from '../apiClient.js';
import { bindLogoutButton, escapeHtml, formatCurrency, requireRole, showToast } from '../auth.js';

let currentCart = null;
let pendingOrderId = null;
let pendingProviderRef = null;
let payModal = null;

async function init() {
    const user = await requireRole(['ROLE_STUDENT']);
    if (!user) return;
    bindLogoutButton();
    payModal = new bootstrap.Modal(document.getElementById('mockPayModal'));
    await loadCart();
}

async function loadCart() {
    const container = document.getElementById('cartContainer');
    try {
        currentCart = await api.get('/cart');
        renderCart(currentCart);
    } catch (err) {
        container.innerHTML = `<div class="text-danger">${escapeHtml(err.message)}</div>`;
    }
}

function renderCart(cart) {
    const container = document.getElementById('cartContainer');
    const placeBtn = document.getElementById('placeOrderBtn');

    document.getElementById('subtotalText').textContent = formatCurrency(cart.subtotal);
    document.getElementById('taxText').textContent = formatCurrency(cart.taxAmount);
    document.getElementById('totalText').textContent = formatCurrency(cart.totalAmount);

    if (!cart.items || cart.items.length === 0) {
        placeBtn.disabled = true;
        container.innerHTML = `
            <div class="text-center py-5">
                <p class="text-muted mb-3">Your cart is empty.</p>
                <a href="/student/menu.html" class="btn btn-uc-primary">Browse Menu</a>
            </div>
        `;
        return;
    }

    placeBtn.disabled = Boolean(cart.hasUnavailableItems);

    container.innerHTML = `
        <div class="d-flex justify-content-between align-items-center pb-3 mb-2 border-bottom">
            <span class="small fw-semibold text-muted">Ordering from: <strong class="text-dark">${escapeHtml(cart.canteenName || 'Outlet')}</strong></span>
            <button class="btn btn-outline-danger btn-sm" id="clearCartBtn">Clear Cart</button>
        </div>
    ` + cart.items.map((item) => `
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3 py-3 border-bottom">
            <div>
                <div class="fw-bold">${escapeHtml(item.name)}</div>
                <div class="small text-muted">${escapeHtml(item.categoryName)} • ${formatCurrency(item.unitPrice)} each</div>
                ${!item.available ? '<span class="badge text-bg-danger mt-1">Unavailable</span>' : ''}
            </div>
            <div class="d-flex align-items-center gap-2">
                <button class="btn btn-uc-outline btn-sm qty-btn" data-id="${item.id}" data-qty="${item.quantity - 1}" ${item.quantity <= 1 ? 'disabled' : ''}>−</button>
                <span class="fw-semibold px-2">${item.quantity}</span>
                <button class="btn btn-uc-outline btn-sm qty-btn" data-id="${item.id}" data-qty="${item.quantity + 1}">+</button>
                <span class="fw-bold ms-3" style="min-width: 72px; text-align: right;">${formatCurrency(item.lineTotal)}</span>
                <button class="btn btn-outline-danger btn-sm ms-2 remove-btn" data-id="${item.id}">Remove</button>
            </div>
        </div>
    `).join('');

    container.querySelectorAll('.qty-btn').forEach((btn) => {
        btn.addEventListener('click', () => updateQty(Number(btn.dataset.id), Number(btn.dataset.qty)));
    });
    container.querySelectorAll('.remove-btn').forEach((btn) => {
        btn.addEventListener('click', () => removeItem(Number(btn.dataset.id)));
    });
    document.getElementById('clearCartBtn')?.addEventListener('click', async () => {
        try {
            currentCart = await api.delete('/cart');
            renderCart(currentCart);
            showToast('Cart cleared');
        } catch (err) {
            showToast(err.message, 'error');
        }
    });
}

async function updateQty(cartItemId, quantity) {
    try {
        currentCart = await api.put(`/cart/items/${cartItemId}`, { quantity });
        renderCart(currentCart);
    } catch (err) {
        showToast(err.message, 'error');
    }
}

async function removeItem(cartItemId) {
    try {
        currentCart = await api.delete(`/cart/items/${cartItemId}`);
        renderCart(currentCart);
        showToast('Item removed');
    } catch (err) {
        showToast(err.message, 'error');
    }
}

document.getElementById('checkoutForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const btn = document.getElementById('placeOrderBtn');
    btn.disabled = true;
    btn.textContent = 'Placing order...';

    const paymentMethod = document.getElementById('paymentMethod').value;
    try {
        const order = await api.post('/orders', {
            pickupTimeSlot: document.getElementById('pickupSlot').value,
            paymentMethod,
            specialInstructions: document.getElementById('instructions').value.trim() || null
        });

        const payInit = await api.post('/payments/initiate', {
            orderId: order.id,
            paymentMethod
        });

        if (paymentMethod === 'RAZORPAY' && payInit.gatewayKey && window.Razorpay) {
            const rzp = new window.Razorpay({
                key: payInit.gatewayKey,
                amount: Math.round(Number(order.totalAmount) * 100),
                currency: 'INR',
                name: 'UCampus',
                description: `Order ${order.orderNumber}`,
                order_id: payInit.providerReference,
                handler: async (rzpResp) => {
                    try {
                        await api.post('/payments/verify', {
                            orderId: order.id,
                            providerReference: rzpResp.razorpay_order_id || payInit.providerReference,
                            success: true,
                            razorpayPaymentId: rzpResp.razorpay_payment_id,
                            razorpaySignature: rzpResp.razorpay_signature
                        });
                        showToast('Razorpay payment confirmed!');
                        window.location.href = '/student/orders.html';
                    } catch (verifyErr) {
                        showToast(verifyErr.message, 'error');
                    }
                },
                modal: {
                    ondismiss: () => {
                        showToast('Payment cancelled. You can retry from Orders.', 'warning');
                        window.location.href = '/student/orders.html';
                    }
                }
            });
            rzp.open();
        } else if (paymentMethod === 'MOCK_ONLINE' || paymentMethod === 'RAZORPAY') {
            pendingOrderId = order.id;
            pendingProviderRef = payInit.providerReference;
            document.getElementById('modalOrderNumber').textContent = order.orderNumber;
            document.getElementById('modalAmount').textContent = formatCurrency(order.totalAmount);
            document.getElementById('modalRef').textContent = pendingProviderRef;
            payModal.show();
        } else {
            showToast(`Order ${order.orderNumber} placed!`);
            window.location.href = '/student/orders.html';
        }
    } catch (err) {
        showToast(err.message, 'error');
        btn.disabled = false;
    } finally {
        btn.textContent = 'Place Order';
    }
});

async function completeMockPayment(success) {
    try {
        await api.post('/payments/verify', {
            orderId: pendingOrderId,
            providerReference: pendingProviderRef,
            success
        });
        payModal.hide();
        showToast(success ? 'Payment confirmed!' : 'Payment marked failed. You can retry or view order.', success ? 'success' : 'warning');
        window.location.href = '/student/orders.html';
    } catch (err) {
        showToast(err.message, 'error');
    }
}

document.getElementById('confirmPayBtn').addEventListener('click', () => completeMockPayment(true));
document.getElementById('failPayBtn').addEventListener('click', () => completeMockPayment(false));

init();
