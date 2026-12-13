import { formatPrice } from '../money.js';

export default function ProductCard({ product, inCart, onAdd }) {
  const soldOut = product.stock === 0;
  const atLimit = inCart >= product.stock;

  return (
    <article className="card">
      <div className="card-image" aria-hidden="true">
        {product.emoji}
      </div>
      <div className="card-body">
        <p className="category">{product.category}</p>
        <h2 className="card-title">{product.name}</h2>
        <p className="description">{product.description}</p>
      </div>
      <div className="card-footer">
        <span className="price">{formatPrice(product.price)}</span>
        <button className="button" onClick={onAdd} disabled={soldOut || atLimit}>
          {soldOut ? 'Sold out' : 'Add to cart'}
        </button>
      </div>
    </article>
  );
}
