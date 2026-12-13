import Totals from './Totals.jsx';

export default function OrderConfirmation({ order, onContinue }) {
  return (
    <main className="panel">
      <h1 className="page-title">Thanks, {order.customer.name}!</h1>
      <p>
        Order <strong>{order.id}</strong> is confirmed. A receipt is on its way to {order.customer.email}.
      </p>
      <ul className="cart-lines">
        {order.lines.map((line) => (
          <li key={line.productId} className="cart-line">
            <span className="cart-name">{line.name}</span>
            <span>×{line.quantity}</span>
          </li>
        ))}
      </ul>
      <Totals quote={order} />
      <button className="button wide" onClick={onContinue}>
        Keep shopping
      </button>
    </main>
  );
}
