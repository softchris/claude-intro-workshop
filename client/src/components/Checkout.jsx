import { useState } from 'react';
import Totals from './Totals.jsx';

export default function Checkout({ quote, onBack, onPlaceOrder }) {
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [error, setError] = useState(null);
  const [submitting, setSubmitting] = useState(false);

  if (!quote) {
    return (
      <main className="panel">
        <p>Your cart is empty.</p>
        <button className="button" onClick={onBack}>
          Back to shop
        </button>
      </main>
    );
  }

  const submit = async (e) => {
    e.preventDefault();
    setError(null);
    setSubmitting(true);
    try {
      await onPlaceOrder({ name, email });
    } catch (err) {
      setError(err.message);
      setSubmitting(false);
    }
  };

  return (
    <main className="panel">
      <button className="link" onClick={onBack}>
        ← Back to shop
      </button>
      <h1 className="page-title">Checkout</h1>
      <form onSubmit={submit} className="checkout">
        <label className="field">
          <span>Name</span>
          <input value={name} onChange={(e) => setName(e.target.value)} required />
        </label>
        <label className="field">
          <span>Email</span>
          <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required />
        </label>
        <Totals quote={quote} />
        {error && <p className="error">{error}</p>}
        <button className="button wide" disabled={submitting}>
          {submitting ? 'Placing order…' : 'Place order'}
        </button>
      </form>
    </main>
  );
}
