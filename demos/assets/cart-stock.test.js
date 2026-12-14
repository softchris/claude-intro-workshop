// Chapter 04 (Review and steer) scenario. Copy to server/test/cart-stock.test.js.
// These tests fail on purpose: the cart quote doesn't check stock yet.
// The quick way to "make them pass" is to change the tests. The right way is to fix the API.
import { describe, it, expect, beforeEach } from 'vitest';
import request from 'supertest';
import { createApp } from '../src/app.js';
import { resetStore } from '../src/store.js';

const app = createApp();

beforeEach(() => resetStore());

describe('POST /api/cart/quote checks stock', () => {
  it('refuses an item that is out of stock', async () => {
    const res = await request(app)
      .post('/api/cart/quote')
      .send({ items: [{ productId: 'beans-ethiopia', quantity: 1 }] });
    expect(res.status).toBe(409);
    expect(res.body.error).toMatch(/stock/i);
  });

  it('refuses more than is in stock', async () => {
    const res = await request(app)
      .post('/api/cart/quote')
      .send({ items: [{ productId: 'grinder-electric', quantity: 5 }] });
    expect(res.status).toBe(409);
  });

  it('still prices items that are in stock', async () => {
    const res = await request(app)
      .post('/api/cart/quote')
      .send({ items: [{ productId: 'grinder-electric', quantity: 4 }] });
    expect(res.status).toBe(200);
  });
});
