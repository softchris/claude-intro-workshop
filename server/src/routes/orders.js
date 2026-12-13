import { Router } from 'express';
import { listProducts, reserveStock, saveOrder, getOrder } from '../store.js';
import { quote, isValidDiscountCode } from '../pricing.js';

export const ordersRouter = Router();

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

// POST /api/orders  { items, discountCode?, customer: { name, email } }
ordersRouter.post('/', (req, res, next) => {
  try {
    const { items, discountCode, customer } = req.body ?? {};

    if (!Array.isArray(items) || items.length === 0) {
      return res.status(400).json({ error: 'Your cart is empty' });
    }
    if (!customer?.name?.trim()) {
      return res.status(400).json({ error: 'Name is required' });
    }
    if (!EMAIL_PATTERN.test(customer?.email ?? '')) {
      return res.status(400).json({ error: 'A valid email is required' });
    }
    if (discountCode && !isValidDiscountCode(discountCode)) {
      return res.status(400).json({ error: 'Unknown discount code' });
    }

    const priced = quote(items, listProducts(), discountCode);
    reserveStock(items);

    const order = saveOrder({
      ...priced,
      customer: { name: customer.name.trim(), email: customer.email.trim() },
      status: 'confirmed',
    });

    res.status(201).json(order);
  } catch (err) {
    next(err);
  }
});

ordersRouter.get('/:id', (req, res) => {
  const order = getOrder(req.params.id);
  if (!order) return res.status(404).json({ error: 'Order not found' });
  res.json(order);
});
