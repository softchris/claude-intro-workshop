# Claude Code in 30 minutes: exercises

Each exercise follows the same shape as the talk: **a problem**, then **the Claude Code command that solves it**. Do them in order: later ones build on earlier ones.

## Before you start (do this before the session)

1. Install Claude Code and sign in. See the [Claude Code docs](https://code.claude.com/docs).
2. Clone this repo and check it runs:
   ```bash
   npm install
   npm test      # should say 19 passed
   npm run dev   # open http://localhost:5173
   ```
3. For exercise 7 you'll need a GitHub account.

---

## 1 · `claude`: get oriented

**Problem:** you've never seen this codebase, and pasting files into a chat window is slow.

```bash
claude
```

Try:

> What does this project do, and where does the pricing logic live?

✅ Claude reads the files itself and points you at `server/src/pricing.js`.

## 2 · `@file`: point Claude at the right place

**Problem:** customers say a cart of exactly £50 is still charged shipping, but the site promises free shipping at £50 or more.

Reproduce it first: in the shop, add 10 × *Paper Filters* (exactly £50.00) and look at the shipping line.

> A £50.00 cart is charged £4.95 shipping. Free shipping should start at £50. Look at @server/src/pricing.js

✅ Claude goes straight to the file, finds the bug and offers a fix. Ask it to add a test for the £50 edge case too, then run `npm test`.

## 3 · `Shift+Tab`: plan before building

**Problem:** bigger changes touch the API, the UI and the tests. You want to agree on the approach before any file changes.

Press **Shift+Tab** until you see plan mode, then:

> Add product search and a category filter. The API should support `?q=` and `?category=` on /api/products, and the shop should have a search box and category buttons. Include tests.

✅ Claude proposes a plan and edits nothing. Push back on one detail, then approve and let it build.

## 4 · `/context`, `/compact`, `/clear`: manage the session

**Problem:** long sessions fill Claude's context with old detail.

```
/context                         see what's using the context window
/compact keep the search plan    summarise and keep going
/clear                           start fresh for a new task
```

✅ Run `/context` before and after each one and compare.

## 5 · `/init` and CLAUDE.md: teach Claude the house rules

**Problem:** Claude doesn't know your project's rules. Try this first, *without* a CLAUDE.md:

> Add an optional gift wrap for £3.50 to the cart and checkout.

Look at how it stored the price. Did it use pence? Did it reuse `formatPrice()`? Undo the change (`git checkout .`), then:

```
/init
```

Open the new `CLAUDE.md` and make sure it contains these rules (add them if not):

```markdown
## Rules
- All money is integer pence. Never use floats for money. Format with formatPrice() in client/src/money.js.
- Discounts apply to products only, never shipping.
- Run tests with `npm test` from the repo root. Add a test for every bug fix.
```

✅ Start a new session (`/clear`), repeat the gift-wrap prompt and compare.

## 6 · Skills: package a playbook

**Problem:** every change needs a changelog entry, and everyone writes them differently.

Create `.claude/skills/changelog/SKILL.md`:

```markdown
---
name: changelog
description: Write CHANGELOG.md entries for recent changes. Use after a fix or feature, or when asked to update the changelog.
---

1. Find what changed: `git status`, `git diff`, and recent commits with `git log --oneline -10`.
2. Add one entry per change under `## Unreleased` in CHANGELOG.md.
3. Format: `- [Fix|Feature] One user-facing sentence. (#issue if known)`
4. Past tense. No file names or internal jargon.
```

Then run:

```
/changelog
```

✅ Your fixes from exercises 2 and 3 appear in `CHANGELOG.md`, in the same format every time. Also try asking in plain English ("log this in the changelog") and watch the skill load by itself.

## 7 · MCP: connect Claude to GitHub

**Problem:** bug reports live in GitHub issues, not in the code.

In your terminal (outside Claude):

```bash
claude mcp add --transport http github https://api.githubcopilot.com/mcp/
```

Then, inside Claude:

```
/mcp
```

Sign in to GitHub if it asks. Then:

> Read the open issue about discount codes in this repo and fix it.

✅ Claude reads the issue, fixes `server/src/pricing.js`, runs the tests and, with your skill, updates the changelog. That's all three layers working together.

---

## Take-home

1. Run `/init` in one of *your* repos and add one rule you keep repeating.
2. Turn one team playbook into a skill.
3. Connect one MCP server you use every day and fix something with it.
