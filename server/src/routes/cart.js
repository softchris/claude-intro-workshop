import { Router } from 'express';
import { listProducts } from '../store.js';
import { quote, isValidDiscountCode, normaliseCode } from '../pricing.js';

export const cartRouter = Router();

// POST /api/cart/quote  { items: [{ productId, quantity }], discountCode? }
cartRouter.post('/quote', (req, res, next) => {
  try {
    const { items = [], discountCode } = req.body ?? {};
    if (!Array.isArray(items)) {
      return res.status(400).json({ error: 'items must be an array' });
    }
    if (discountCode && !isValidDiscountCode(discountCode)) {
      return res
        .status(400)
        .json({ error: `Unknown discount code: ${normaliseCode(discountCode)}` });
    }
    res.json(quote(items, listProducts(), discountCode));
  } catch (err) {
    next(err);
  }
});
