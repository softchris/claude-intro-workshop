# Brew & Co. — a practice shop for learning Claude Code

![The Brew & Co. storefront: a grid of coffee gear with prices and Add to cart buttons, and a cart panel showing items, a discount code field, totals and a Go to checkout button](docs/images/storefront.png)

## What is this?

Brew & Co. is a small online shop that sells coffee gear. Visitors can browse the catalogue, add items to a cart, apply a discount code and place an order.

It exists to be **worked on with Claude Code**. It's the practice repo for the 2-hour *Claude Code workshop* (and its 30-minute version), where you use Claude Code to explore it safely, fix its bugs, plan and test new features, review what it did, and connect it to GitHub. It's deliberately:

- **Small enough to understand in five minutes:** about a dozen source files, no database and no accounts.
- **Real enough to be worth fixing:** a React front end, a Node.js API, business rules and a test suite.
- **Slightly broken on purpose:** the pricing code has a couple of bugs for you to find.

👉 **Doing the workshop? Start with [WORKSHOP.md](WORKSHOP.md).**

## Run it

You need **Node.js 20 or later**.

```bash
git clone https://github.com/softchris/claude-intro-workshop.git
cd claude-intro-workshop
npm install
npm run dev
```

`npm run dev` starts two processes side by side:

| Process | URL | What it is |
| --- | --- | --- |
| `web` | http://localhost:5173 | The React storefront (open this one) |
| `api` | http://localhost:3001/api/products | The Express API |

Both reload automatically when you change a file. Press `Ctrl+C` to stop them.

Other commands, all run from the repo root:

```bash
npm test        # run the API test suite (Vitest + Supertest)
npm run build   # build the React app into client/dist
npm start       # run the API on its own
```

## How it works

```
Browser ──▶ React app (Vite, :5173) ──/api/*──▶ Express API (:3001) ──▶ in-memory store
```

- The **React app** keeps the cart in component state. Whenever the cart or the discount code changes, it asks the API for a fresh price quote, so all pricing rules live on the server.
- **Vite proxies** every `/api` request to the API on port 3001, so the browser only ever talks to one address and there's no CORS setup.
- The **Express API** prices carts, checks and reserves stock, and saves orders.
- **Data lives in memory,** seeded from `server/src/data/products.js`. Restarting the API resets stock and orders, which makes it easy to start a demo again from scratch.

This is an npm workspaces monorepo: one `npm install` at the root installs both `client/` and `server/`.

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
