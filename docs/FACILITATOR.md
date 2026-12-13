# Facilitator notes (spoilers)

## Planted bugs

Both live in `server/src/pricing.js`, and the existing tests pass despite them, so attendees have to find and test them.

| Bug | Where | Symptom | Fix |
| --- | --- | --- | --- |
| Free-shipping threshold off by one | `calculateShipping()` | A cart of exactly £50.00 is charged £4.95 | `>` should be `>=` |
| Discount includes shipping | `quote()` | `WELCOME10` on a £22 cart takes £2.70 off, not £2.20 | Discount on `subtotal` only, not `subtotal + shipping` |

Fastest live repro for both at once: add *Ceramic Pour-Over Dripper* (£22) and *Brew Scale with Timer* (£28), and enter `WELCOME10`. The cart shows £4.95 shipping on £50.00 and a £5.50 discount; the correct figures are free shipping and £5.00 off.

## Before the session

- [ ] Create the two GitHub issues from `docs/issues/` on this repo (exercise 7 reads them through MCP).
- [ ] Pre-authenticate the GitHub MCP server on the demo machine.
- [ ] Record the demo videos for the slides: see [demos/README.md](../demos/README.md).
- [ ] Reset the repo afterwards: `git stash -u` or `git checkout . && git clean -fd`.

## Suggested demo branch flow

Present from a clean `main`. If a live step goes wrong, `git checkout .` resets everything in seconds, because there's no database.
