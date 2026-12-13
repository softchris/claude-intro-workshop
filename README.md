# Brew & Co. — a practice shop for learning Claude Code

A small coffee-gear shop built with **React** (Vite) and **Node.js** (Express). It's the practice repo for the *Claude Code in 30 minutes* workshop: small enough to understand in a few minutes, real enough to have bugs worth fixing.

👉 **Doing the workshop? Start with [WORKSHOP.md](WORKSHOP.md).**

## Quick start

You need Node.js 20 or later.

```bash
npm install
npm run dev
```

- Shop: http://localhost:5173
- API: http://localhost:3001/api/products

```bash
npm test        # run the API test suite (Vitest + Supertest)
npm run build   # build the React app
```

## What's inside

```
client/                 React storefront (Vite)
  src/App.jsx           page state: cart, quote, checkout flow
  src/components/       ProductList, Cart, Checkout, Totals, …
  src/money.js          formatPrice() for display
server/                 Express API
  src/app.js            wires up the routes
  src/pricing.js        subtotal, shipping and discount rules
  src/store.js          in-memory products and orders
  src/routes/           /api/products, /api/cart, /api/orders
  test/                 API and pricing tests
```

Data lives in memory, so restarting the API resets stock and orders.

## API

| Method | Path | What it does |
| --- | --- | --- |
| GET | `/api/products` | List the catalogue |
| GET | `/api/products/:id` | One product |
| POST | `/api/cart/quote` | Price a cart: `{ items: [{ productId, quantity }], discountCode? }` |
| POST | `/api/orders` | Place an order: `{ items, discountCode?, customer: { name, email } }` |
| GET | `/api/orders/:id` | Fetch an order |

## Business rules

- All money is stored and calculated as **integer pence** (`£12.50` is `1250`). The client formats it for display only.
- Shipping is **£4.95**, and **free on orders of £50 or more** (product subtotal).
- Discount codes (`WELCOME10`, `BREW20`) take a percentage off **products only, never shipping**.
- An order reserves stock for every line or for none of them.

Read these rules carefully. The code doesn't follow all of them yet 😉
