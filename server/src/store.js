// In-memory data store. Restarting the server resets everything.
import { seedProducts } from './data/products.js';

let products = [];
let orders = new Map();
let nextOrderNumber = 1;

export function resetStore() {
  products = seedProducts.map((p) => ({ ...p }));
  orders = new Map();
  nextOrderNumber = 1;
}

resetStore();

export function listProducts() {
  return products;
}

export function getProduct(id) {
  return products.find((p) => p.id === id);
}

/**
 * Reserves stock for every item, or none of them if any item is short.
 */
export function reserveStock(items) {
  for (const { productId, quantity } of items) {
    const product = getProduct(productId);
    if (product.stock < quantity) {
      const err = new Error(`Not enough stock for ${product.name}`);
      err.status = 409;
      throw err;
    }
  }
  for (const { productId, quantity } of items) {
    getProduct(productId).stock -= quantity;
  }
}

export function saveOrder(order) {
  const id = `ord_${String(nextOrderNumber++).padStart(4, '0')}`;
  const saved = { id, createdAt: new Date().toISOString(), ...order };
  orders.set(id, saved);
  return saved;
}

export function getOrder(id) {
  return orders.get(id);
}

export function listOrders() {
  return [...orders.values()];
}
