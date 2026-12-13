import { describe, it, expect, beforeEach } from 'vitest';
import request from 'supertest';
import { createApp } from '../src/app.js';
import { resetStore, getProduct } from '../src/store.js';

const app = createApp();
const customer = { name: 'Ada Lovelace', email: 'ada@example.com' };

beforeEach(() => resetStore());

describe('GET /api/products', () => {
  it('lists the catalogue', async () => {
    const res = await request(app).get('/api/products');
    expect(res.status).toBe(200);
    expect(res.body.length).toBeGreaterThan(5);
    expect(res.body[0]).toHaveProperty('price');
  });

  it('returns one product', async () => {
    const res = await request(app).get('/api/products/french-press');
    expect(res.status).toBe(200);
    expect(res.body.name).toMatch(/French Press/);
  });

  it('404s for an unknown product', async () => {
    const res = await request(app).get('/api/products/nope');
    expect(res.status).toBe(404);
  });
});

describe('POST /api/cart/quote', () => {
  it('prices a cart', async () => {
    const res = await request(app)
      .post('/api/cart/quote')
      .send({ items: [{ productId: 'filters-100', quantity: 2 }] });
    expect(res.status).toBe(200);
    expect(res.body.subtotal).toBe(1000);
    expect(res.body.total).toBe(1495);
  });

  it('rejects an unknown discount code', async () => {
    const res = await request(app)
      .post('/api/cart/quote')
      .send({ items: [{ productId: 'filters-100', quantity: 1 }], discountCode: 'FREESTUFF' });
    expect(res.status).toBe(400);
    expect(res.body.error).toMatch(/FREESTUFF/);
  });
});

describe('POST /api/orders', () => {
  it('creates an order and reduces stock', async () => {
    const before = getProduct('kettle-gooseneck').stock;
    const res = await request(app)
      .post('/api/orders')
      .send({ items: [{ productId: 'kettle-gooseneck', quantity: 2 }], customer });

    expect(res.status).toBe(201);
    expect(res.body.id).toBe('ord_0001');
    expect(res.body.total).toBe(13000);
    expect(getProduct('kettle-gooseneck').stock).toBe(before - 2);

    const fetched = await request(app).get(`/api/orders/${res.body.id}`);
    expect(fetched.body.customer.email).toBe('ada@example.com');
  });

  it('refuses items that are out of stock', async () => {
    const res = await request(app)
      .post('/api/orders')
      .send({ items: [{ productId: 'beans-ethiopia', quantity: 1 }], customer });
    expect(res.status).toBe(409);
  });

  it('does not reserve anything when one item is short', async () => {
    await request(app)
      .post('/api/orders')
      .send({
        items: [
          { productId: 'filters-100', quantity: 1 },
          { productId: 'grinder-electric', quantity: 99 },
        ],
        customer,
      });
    expect(getProduct('filters-100').stock).toBe(200);
  });

  it('requires a valid email', async () => {
    const res = await request(app)
      .post('/api/orders')
      .send({ items: [{ productId: 'filters-100', quantity: 1 }], customer: { name: 'Ada', email: 'nope' } });
    expect(res.status).toBe(400);
  });

  it('rejects an empty cart', async () => {
    const res = await request(app).post('/api/orders').send({ items: [], customer });
    expect(res.status).toBe(400);
  });
});
