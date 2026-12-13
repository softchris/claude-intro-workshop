import ProductCard from './ProductCard.jsx';

export default function ProductList({ products, cart, onAdd }) {
  return (
    <section>
      <h1 className="page-title">Coffee gear</h1>
      <p className="subtitle">Free UK shipping on orders of £50 or more.</p>
      <div className="grid">
        {products.map((product) => (
          <ProductCard
            key={product.id}
            product={product}
            inCart={cart[product.id] ?? 0}
            onAdd={() => onAdd(product.id)}
          />
        ))}
      </div>
    </section>
  );
}
