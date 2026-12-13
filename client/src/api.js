async function request(path, options = {}) {
  const res = await fetch(`/api${path}`, {
    headers: { 'Content-Type': 'application/json' },
    ...options,
  });
  const body = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(body.error ?? `Request failed (${res.status})`);
  return body;
}

export const api = {
  getProducts: () => request('/products'),
  getQuote: (items, discountCode) =>
    request('/cart/quote', { method: 'POST', body: JSON.stringify({ items, discountCode }) }),
  placeOrder: (items, discountCode, customer) =>
    request('/orders', {
      method: 'POST',
      body: JSON.stringify({ items, discountCode, customer }),
    }),
};
