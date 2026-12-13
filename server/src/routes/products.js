import { Router } from 'express';
import { listProducts, getProduct } from '../store.js';

export const productsRouter = Router();

productsRouter.get('/', (req, res) => {
  res.json(listProducts());
});

productsRouter.get('/:id', (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).json({ error: 'Product not found' });
  res.json(product);
});
