# Recording the demo videos

The deck has a **DEMO** slide and then a **video** slide for each demo. These scripts record every video on your machine, using **your own signed-in Claude Code**, with [VHS](https://github.com/charmbracelet/vhs). VHS types the commands for you, so every take is consistent.

The demos tell one story, in order, on the Brew & Co. shop:

| # | Demo | What happens |
| --- | --- | --- |
| 01 | `claude` | Getting to know the codebase |
| 02 | `@file` | Fixing the £50 free-shipping bug |
| 03 | `Shift+Tab` | Planning, then building, product search and filters |
| 04 | `/context` | Checking how full the session is |
| 05 | `/compact` | Compacting, then carrying on |
| 06 | `/clear` | Starting fresh |
| 07 | (no rules yet) | Adding gift wrap without CLAUDE.md, then throwing it away |
| 08 | `/init` | Generating CLAUDE.md |
| 09 | CLAUDE.md | Adding house rules, then gift wrap again |
| 10 | `SKILL.md` | Showing the changelog skill |
| 11 | `/changelog` | Running the skill |
| 12 | `claude mcp add` | Connecting GitHub |
| 13 | `/mcp` | Fixing the discount bug straight from a GitHub issue |

Demo 13 is also the opening "where we're heading" clip.

## One-time setup

1. **Install VHS:** `brew install vhs`
2. **Check Claude Code is signed in:** run `claude` once in any folder.
3. **Create the two GitHub issues** that demo 13 reads (from the repo root):
   ```bash
   gh issue create --title "Orders of exactly £50 are charged shipping" --body-file docs/issues/01-free-shipping-threshold.md --label bug
   gh issue create --title "Discount codes are taking money off shipping" --body-file docs/issues/02-discount-includes-shipping.md --label bug
   ```
4. **Create a GitHub token** for the MCP demos: a fine-grained personal access token with read access to this repo's issues. Then:
   ```bash
   export GITHUB_PAT=github_pat_...
   ```
   The token never appears on screen: the tape types `$GITHUB_PAT`, not its value.

## Record

From the repo root:

```bash
./demos/record-all.sh 01   # quick check first: records demo 01 only
./demos/record-all.sh      # then record everything (around 30 minutes)
```

Clips land in `demos/out/` as `01-orient.mp4`, `02-at-file.mp4` and so on (that folder is git-ignored).

How it works:
- The script copies the repo to a temporary folder and records there, so your working tree is never touched.
- `demos/assets/settings.local.json` pre-approves file edits, `npm test`, read-only git commands and the GitHub MCP tools, so no take stalls on a permission prompt. Nothing else is pre-approved.
- After each demo, VHS commits the result off camera, so the next demo starts where the story left off. Demo 07 is thrown away with `git reset --hard`, because its point is the "before".
- `claude -c` continues the previous session for demos 04 to 06, so there's real history to inspect, compact and clear.

## If a take goes wrong

- **The clip ends while Claude is still working:** open the demo's `.tape` file in `demos/tapes/`, increase the `Sleep` after the prompt, and record again.
- **Long pauses:** that's expected, since Claude's speed varies. Trim the clips, or send them to me and I'll trim them and drop them into the deck.
- **Re-recording one demo:** `./demos/record-all.sh 05` records only demo 05, but in a fresh copy of the repo, so demos that depend on earlier ones (03 to 06, 09 to 13) look different. Recording everything again is the most reliable fix.

## Recording by hand instead

Each tape file is readable: the `Type` lines are exactly what to type. You can follow them in your own terminal while recording with QuickTime or `Cmd+Shift+5`.
