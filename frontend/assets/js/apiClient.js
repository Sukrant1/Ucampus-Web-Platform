const DEFAULT_API_BASE =
    window.UCAMPUS_API_BASE ||
    (window.location.port === '80' || window.location.port === '' || window.location.port === '8080'
        ? '/api/v1'
        : 'http://localhost:8080/api/v1');

export class ApiError extends Error {
    constructor(message, status, data = null) {
        super(message);
        this.name = 'ApiError';
        this.status = status;
        this.data = data;
    }
}

function getCookie(name) {
    const prefix = `${name}=`;
    const parts = document.cookie.split(';');
    for (const part of parts) {
        const trimmed = part.trim();
        if (trimmed.startsWith(prefix)) {
            return decodeURIComponent(trimmed.substring(prefix.length));
        }
    }
    return null;
}

async function ensureCsrfCookie() {
    if (!getCookie('XSRF-TOKEN')) {
        await fetch(`${DEFAULT_API_BASE}/auth/csrf`, {
            method: 'GET',
            credentials: 'include'
        });
    }
}

export async function apiRequest(path, options = {}) {
    const method = (options.method || 'GET').toUpperCase();
    const headers = { ...(options.headers || {}) };

    if (options.body !== undefined && !(options.body instanceof FormData)) {
        headers['Content-Type'] = 'application/json';
    }

    if (['POST', 'PUT', 'PATCH', 'DELETE'].includes(method)) {
        await ensureCsrfCookie();
        const xsrf = getCookie('XSRF-TOKEN');
        if (xsrf) {
            headers['X-XSRF-TOKEN'] = xsrf;
        }
    }

    const response = await fetch(`${DEFAULT_API_BASE}${path}`, {
        method,
        credentials: 'include',
        headers,
        body: options.body !== undefined && !(options.body instanceof FormData)
            ? JSON.stringify(options.body)
            : options.body
    });

    let payload = null;
    const contentType = response.headers.get('content-type') || '';
    if (contentType.includes('application/json')) {
        payload = await response.json();
    }

    if (!response.ok) {
        const msg = payload?.message || `Request failed (${response.status})`;
        throw new ApiError(msg, response.status, payload);
    }

    return payload?.data !== undefined ? payload.data : payload;
}

export const api = {
    get: (path) => apiRequest(path, { method: 'GET' }),
    post: (path, body) => apiRequest(path, { method: 'POST', body }),
    put: (path, body) => apiRequest(path, { method: 'PUT', body }),
    patch: (path, body) => apiRequest(path, { method: 'PATCH', body }),
    delete: (path) => apiRequest(path, { method: 'DELETE' })
};
