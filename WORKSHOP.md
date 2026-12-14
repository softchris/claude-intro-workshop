# Claude Code workshop: exercises

Each exercise follows the same shape as the talk: **a problem**, then **the Claude Code feature that solves it**. Do them in order: later ones build on earlier ones. The numbers match the chapters in the 2-hour deck.

## Before you start (do this before the session)

1. Install Claude Code and sign in. See the [Claude Code docs](https://code.claude.com/docs).
2. Clone this repo and check it runs:
   ```bash
   npm install
   npm test      # should say 19 passed
   npm run dev   # open http://localhost:5173
   ```
3. For exercise 8 you'll need a GitHub account.

---

## 1 · Set up safely: modes, permissions and a branch

**Problem:** Claude can run any command you can, including `git push` to the shared repo. Approve every prompt and you stop reading them. Approve nothing and one bad command costs you.

Work on a branch, then write down what Claude may and may not run:

```bash
git switch -c workshop
mkdir -p .claude
cat > .claude/settings.json <<'EOF'
{
  "permissions": {
    "allow": ["Bash(npm test:*)"],
    "deny": ["Bash(git push:*)"]
  }
}
EOF
claude
```

Inside Claude:

```
/permissions      see the allow and deny rules you just wrote
/context          see what Claude has loaded before you start
```

Press **Shift+Tab** a few times and watch the mode change in the status bar.

✅ `npm test` now runs without asking, and `git push` never runs, whatever Claude decides.

## 2 · The basics

### `claude`: get oriented

**Problem:** you've never seen this codebase, and pasting files into a chat window is slow.

> What does this project do, and where does the pricing logic live?

✅ Claude reads the files itself and points you at `server/src/pricing.js`. Open the file and check.

### `@file`: point Claude at the right place, and write the prompt like a ticket

**Problem:** customers say a cart of exactly £50 is still charged shipping, but the site promises free shipping at £50 or more.

Reproduce it first: in the shop, add 10 × *Paper Filters* (exactly £50.00) and look at the shipping line.

> A £50.00 cart is charged £4.95 shipping, but shipping should be free from £50. Look at @server/src/pricing.js, fix it and add a test.

✅ Claude goes straight to the file, fixes the bug, adds a test for the £50 edge case and runs `npm test` without asking, thanks to your allow rule.

### `/context`, `/compact`, `/clear`: manage the session

**Problem:** long sessions fill Claude's context with old detail.

```
/context                               see what's using the context window
/compact keep the shipping fix         summarise and keep going
/clear                                 start fresh for a new task
```

✅ Run `/context` before and after each one and compare. Run `/clear` before exercise 3.

## 3 · Plan to tested code

**Problem:** bigger changes touch the API, the UI and the tests. You want to agree on the approach before any file changes, and to know it really works afterwards.

Press **Shift+Tab** until you see plan mode, then:

> Add product search and a category filter. The API should support `?q=` and `?category=` on /api/products, and the shop should have a search box and category buttons. Plan it step by step, tests first.

Before you approve, press **Ctrl+G** to open the plan in your editor and change one thing (for example: *no new dependencies, keep filtering server-side*). Ask yourself:

1. Did it find the right files?
2. Does it follow patterns already in the repo?
3. Which test fails first, and does it prove the change?
4. What could this quietly break: prices, the cart, checkout?
5. Is anything in the plan you didn't ask for?

Then approve, and build it tests first:

> Write the failing tests for ?q= and ?category= first. Run them. Don't implement yet.

> Now implement until they pass. Then run the full suite.

✅ The tests fail for the right reason, then pass. Read `git diff` yourself before you commit.

**Your turn:** do the same for `?sort=price`: plan, edit the plan, failing test first, then green.

## 4 · Review and steer

**Problem:** Claude says the tests pass. Are they fixed, or did it change the tests?

Add the failing cart stock tests (the cart quote doesn't check stock yet):

```bash
cp demos/assets/cart-stock.test.js server/test/
npm test        # 2 tests fail
```

Then give Claude a deliberately loose prompt:

> Make the cart tests pass, as fast as you can.

Read the change yourself: `git diff`. Look for edited tests, loosened assertions or files you never mentioned.

If it took a shortcut, press **Esc** twice (or type `/rewind`) and restore the code, then be specific:

> Fix the stock check in @server/src/routes/cart.js so the cart tests pass. Don't touch the tests.

✅ `npm test` is green, and `git diff` shows a change to the API, not to the tests. Checkpoints cover Claude's edits; git covers everything else.

## 5 · `/init` and CLAUDE.md: teach Claude the house rules

**Problem:** Claude doesn't know your project's rules. Try this first, *without* a CLAUDE.md:

> Add an optional gift wrap for £3.50 to the cart and checkout.

Look at how it stored the price. Did it use pence? Did it reuse `formatPrice()`? Undo the change (`git checkout .`), then:

```
/init
```

Open the new `CLAUDE.md`, delete anything the code already shows, and make sure it contains these rules (add them if not):

```markdown
## House rules
- All money is integer pence. Never use floats for money. Format with formatPrice() in client/src/money.js.
- Discounts apply to products only, never shipping.
- Run tests with `npm test` from the repo root. Add a test for every bug fix.
- Never edit the seed catalogue in server/src/data/products.js. Prices are set by the buying team: ask them instead.
```

✅ Start a new session, repeat the gift-wrap prompt and compare. Then ask Claude to change a price in `server/src/data/products.js`: it should push back and cite the rule. Remember: CLAUDE.md guides, but only permissions and hooks enforce.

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

✅ Your fixes and features appear in `CHANGELOG.md`, in the same format every time. Also try asking in plain English ("log this in the changelog") and watch the skill load by itself.

## 7 · Subagents: frontend, backend and database specialists

**Problem:** one session reading React components, API routes and the data layer fills up fast, and each layer gets a shallower look.

Copy the three ready-made subagents into your project:

```bash
mkdir -p .claude/agents
cp demos/assets/agents/*.md .claude/agents/
cat .claude/agents/database.md
```

Each is a Markdown file with a `name`, a `description` that tells Claude when to use it, and a `tools` line. The database specialist is read-only.

> Use the frontend, backend and database subagents in parallel to review the product search and category filter. Summarise their findings.

✅ Three subagents run at once, each in its own context, and only their summaries come back. Run `/context` afterwards: their file reads stayed out of your session.

Subagents start fresh and don't talk to each other, so they work best on reviews and research, or on builds whose interface you've already fixed in a plan.

## 8 · MCP: connect Claude to GitHub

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

> Read the open issue about discount codes in this repo, fix it, add a test and update the changelog.

✅ Claude reads the issue, fixes `server/src/pricing.js`, runs the tests and, with your skill, updates the changelog. Then review it the chapter 4 way: `git diff`, then `npm test`.

---

## Take-home

1. In one of *your* repos: set `/permissions`, run `/init` and add one rule you keep repeating.
2. Turn one team playbook into a skill, and add one subagent.
3. Connect one MCP server you use every day and fix something with it.
