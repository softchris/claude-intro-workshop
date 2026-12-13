import { describe, it, expect } from 'vitest';
import { calculateShipping, quote, SHIPPING_FEE } from '../src/pricing.js';

const products = [
  { id: 'a', name: 'Item A', price: 2000 },
  { id: 'b', name: 'Item B', price: 3000 },
];

describe('calculateShipping', () => {
  it('charges nothing for an empty cart', () => {
    expect(calculateShipping(0)).toBe(0);
  });

  it('charges the flat fee for small orders', () => {
    expect(calculateShipping(2000)).toBe(SHIPPING_FEE);
  });

  it('is free for large orders', () => {
    expect(calculateShipping(6000)).toBe(0);
  });
});

describe('quote', () => {
  it('adds up line totals', () => {
    const result = quote([{ productId: 'a', quantity: 2 }], products);
    expect(result.subtotal).toBe(4000);
    expect(result.lines[0].lineTotal).toBe(4000);
  });

  it('adds shipping to small orders', () => {
    const result = quote([{ productId: 'a', quantity: 1 }], products);
    expect(result.total).toBe(2000 + SHIPPING_FEE);
  });

  it('applies a percentage discount code, case-insensitively', () => {
    const result = quote(
      [
        { productId: 'a', quantity: 1 },
        { productId: 'b', quantity: 2 },
      ],
      products,
      ' welcome10 ',
    );
    expect(result.subtotal).toBe(8000);
    expect(result.shipping).toBe(0);
    expect(result.discountCode).toBe('WELCOME10');
    expect(result.discount).toBe(800);
    expect(result.total).toBe(7200);
  });

  it('ignores an empty discount code', () => {
    const result = quote([{ productId: 'b', quantity: 2 }], products, '');
    expect(result.discount).toBe(0);
    expect(result.discountCode).toBeNull();
  });

  it('rejects unknown products', () => {
    expect(() => quote([{ productId: 'nope', quantity: 1 }], products)).toThrow(/Unknown product/);
  });

  it('rejects zero or fractional quantities', () => {
    expect(() => quote([{ productId: 'a', quantity: 0 }], products)).toThrow(/Invalid quantity/);
    expect(() => quote([{ productId: 'a', quantity: 1.5 }], products)).toThrow(/Invalid quantity/);
  });
});
