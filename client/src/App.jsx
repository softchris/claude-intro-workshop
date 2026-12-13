import { useEffect, useMemo, useState } from 'react';
import { api } from './api.js';
import ProductList from './components/ProductList.jsx';
import Cart from './components/Cart.jsx';
import Checkout from './components/Checkout.jsx';
import OrderConfirmation from './components/OrderConfirmation.jsx';

export default function App() {
  const [products, setProducts] = useState([]);
  const [loadError, setLoadError] = useState(null);
  const [cart, setCart] = useState({}); // { [productId]: quantity }
  const [discountCode, setDiscountCode] = useState('');
  const [quote, setQuote] = useState(null);
  const [quoteError, setQuoteError] = useState(null);
  const [view, setView] = useState('shop'); // 'shop' | 'checkout' | 'done'
  const [order, setOrder] = useState(null);

  const loadProducts = () =>
    api
      .getProducts()
      .then(setProducts)
      .catch((err) => setLoadError(err.message));

  useEffect(() => {
    loadProducts();
  }, []);

  const items = useMemo(
    () => Object.entries(cart).map(([productId, quantity]) => ({ productId, quantity })),
    [cart],
  );

  useEffect(() => {
    if (items.length === 0) {
      setQuote(null);
      setQuoteError(null);
      return;
    }
    let cancelled = false;
    api
      .getQuote(items, discountCode || undefined)
      .then((q) => {
        if (!cancelled) {
          setQuote(q);
          setQuoteError(null);
        }
      })
      .catch((err) => !cancelled && setQuoteError(err.message));
    return () => {
      cancelled = true;
    };
  }, [items, discountCode]);

  const addToCart = (productId) =>
    setCart((c) => ({ ...c, [productId]: (c[productId] ?? 0) + 1 }));

  const setQuantity = (productId, quantity) =>
    setCart((c) => {
      const next = { ...c };
      if (quantity <= 0) delete next[productId];
      else next[productId] = quantity;
      return next;
    });

  const placeOrder = async (customer) => {
    const placed = await api.placeOrder(items, discountCode || undefined, customer);
    setOrder(placed);
    setCart({});
    setDiscountCode('');
    setView('done');
    loadProducts(); // stock has changed
  };

  const itemCount = items.reduce((n, i) => n + i.quantity, 0);

  return (
    <div className="app">
      <header className="header">
        <button className="brand" onClick={() => setView('shop')}>
          Brew &amp; Co.
        </button>
        <span className="cart-count">
          {itemCount} {itemCount === 1 ? 'item' : 'items'} in cart
        </span>
      </header>

      {loadError && <p className="error">Couldn’t load products: {loadError}. Is the API running?</p>}

      {view === 'shop' && (
        <main className="layout">
          <ProductList products={products} cart={cart} onAdd={addToCart} />
          <Cart
            products={products}
            cart={cart}
            quote={quote}
            quoteError={quoteError}
            discountCode={discountCode}
            onDiscountCode={setDiscountCode}
            onQuantity={setQuantity}
            onCheckout={() => setView('checkout')}
          />
        </main>
      )}

      {view === 'checkout' && (
        <Checkout quote={quote} onBack={() => setView('shop')} onPlaceOrder={placeOrder} />
      )}

      {view === 'done' && order && (
        <OrderConfirmation order={order} onContinue={() => setView('shop')} />
      )}
    </div>
  );
}
