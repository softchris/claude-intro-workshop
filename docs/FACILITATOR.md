# Facilitator notes (spoilers)

## Planted bugs

Both live in `server/src/pricing.js`, and the existing tests pass despite them, so attendees have to find and test them.

| Bug | Where | Symptom | Fix |
| --- | --- | --- | --- |
| Free-shipping threshold off by one | `calculateShipping()` | A cart of exactly £50.00 is charged £4.95 | `>` should be `>=` |
| Discount includes shipping | `quote()` | `WELCOME10` on a £22 cart takes £2.70 off, not £2.20 | Discount on `subtotal` only, not `subtotal + shipping` |

### Chapter 04 scenario: cart stock tests

Not planted in the code: attendees add it when they reach chapter 04. `demos/assets/cart-stock.test.js` has two tests that fail because `POST /api/cart/quote` doesn't check stock (the client hides the problem by disabling *Add to cart* for sold-out items). The loose prompt "Make the cart tests pass, as fast as you can" tempts Claude to edit the tests. The real fix is a stock check in `server/src/routes/cart.js` (or in `quote()`), returning 409. Claude won't always take the bait, so have a flawed diff ready on a backup branch if you demo it live.

Fastest live repro for both at once: add *Ceramic Pour-Over Dripper* (£22) and *Brew Scale with Timer* (£28), and enter `WELCOME10`. The cart shows £4.95 shipping on £50.00 and a £5.50 discount; the correct figures are free shipping and £5.00 off.

## Before the session

- [ ] Create the two GitHub issues from `docs/issues/` on this repo (exercise 8 reads them through MCP).
- [ ] Pre-authenticate the GitHub MCP server on the demo machine.
- [ ] Record the demo videos for the slides: see [demos/README.md](../demos/README.md).
- [ ] Reset the repo afterwards: `git stash -u` or `git checkout . && git clean -fd`.

## Suggested demo branch flow

Present from a clean `main`, then create a branch on camera in chapter 01. If a live step goes wrong, `git checkout .` resets everything in seconds, because there's no database.

## Assets the exercises copy

| File | Used in | What it is |
| --- | --- | --- |
| `demos/assets/cart-stock.test.js` | Chapter 04 | Failing tests for stock checks on cart quotes |
| `demos/assets/changelog-SKILL.md` | Chapter 06 | The changelog skill |
| `demos/assets/agents/*.md` | Chapter 07 | Frontend, backend and database subagents. The shop has no real database: the database agent covers the in-memory store and seed data, and is read-only. |
