import { formatPrice } from '../money.js';
import Totals from './Totals.jsx';

export default function Cart({
  products,
  cart,
  quote,
  quoteError,
  discountCode,
  onDiscountCode,
  onQuantity,
  onCheckout,
}) {
  const entries = Object.entries(cart);

  return (
    <aside className="cart">
      <h2>Your cart</h2>

      {entries.length === 0 && <p className="muted">Your cart is empty.</p>}

      <ul className="cart-lines">
        {entries.map(([productId, quantity]) => {
          const product = products.find((p) => p.id === productId);
          if (!product) return null;
          return (
            <li key={productId} className="cart-line">
              <span className="cart-name">{product.name}</span>
              <div className="qty">
                <button aria-label={`Remove one ${product.name}`} onClick={() => onQuantity(productId, quantity - 1)}>
                  −
                </button>
                <span>{quantity}</span>
                <button
                  aria-label={`Add one ${product.name}`}
                  onClick={() => onQuantity(productId, quantity + 1)}
                  disabled={quantity >= product.stock}
                >
                  +
                </button>
              </div>
              <span className="cart-price">{formatPrice(product.price * quantity)}</span>
            </li>
          );
        })}
      </ul>

      {entries.length > 0 && (
        <>
          <label className="field">
            <span>Discount code</span>
            <input
              value={discountCode}
              onChange={(e) => onDiscountCode(e.target.value)}
              placeholder="e.g. WELCOME10"
            />
          </label>

          {quoteError && <p className="error">{quoteError}</p>}
          {quote && <Totals quote={quote} />}

          <button className="button wide" onClick={onCheckout} disabled={!quote || !!quoteError}>
            Go to checkout
          </button>
        </>
      )}
    </aside>
  );
}
