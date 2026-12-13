import { formatPrice } from '../money.js';

export default function Totals({ quote }) {
  return (
    <dl className="totals">
      <dt>Subtotal</dt>
      <dd>{formatPrice(quote.subtotal)}</dd>
      <dt>Shipping</dt>
      <dd>{quote.shipping === 0 ? 'Free' : formatPrice(quote.shipping)}</dd>
      {quote.discount > 0 && (
        <>
          <dt>Discount ({quote.discountCode})</dt>
          <dd>−{formatPrice(quote.discount)}</dd>
        </>
      )}
      <dt className="total">Total</dt>
      <dd className="total">{formatPrice(quote.total)}</dd>
    </dl>
  );
}
