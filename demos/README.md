# Recording the demo videos

The deck has a **DEMO** slide and then a **video** slide for each demo. These scripts record every video on your machine, using **your own signed-in Claude Code**, with [VHS](https://github.com/charmbracelet/vhs). VHS types the commands for you, so every take is consistent.

The demos tell one story, in order, on the Brew & Co. shop. The numbers match the **DEMO** slides in the 2-hour *Claude Code workshop* deck:

| # | Chapter | Demo | What happens |
| --- | --- | --- | --- |
| 01 | 01 Set up safely | `/permissions` | A branch, allow `npm test`, deny `git push`, cycle modes |
| 02 | 01 Set up safely | `claude` | Getting to know the codebase |
| 03 | 02 The basics | `@file` | Fixing the £50 free-shipping bug |
| 04 | 02 The basics | `/context` | Checking how full the session is |
| 05 | 02 The basics | `/compact` | Compacting, then carrying on |
| 06 | 02 The basics | `/clear` | Starting fresh |
| 07 | 03 Plan to tested code | `Shift+Tab` | Planning product search and filters (plan only) |
| 08 | 03 Plan to tested code | `Ctrl+G` | Editing the plan before approving |
| 09 | 03 Plan to tested code | tests first | Failing tests, then implement search, then the full suite |
| 10 | 04 Review and steer | (loose prompt) | Catching a shortcut on the cart stock tests |
| 11 | 04 Review and steer | `/rewind` | Rewinding, then correcting with specifics |
| 12 | 05 CLAUDE.md | (no rules yet) | Adding gift wrap without CLAUDE.md, then throwing it away |
| 13 | 05 CLAUDE.md | `/init` | Generating CLAUDE.md |
| 14 | 05 CLAUDE.md | CLAUDE.md | Adding house rules, then gift wrap again |
| 15 | 05 CLAUDE.md | CLAUDE.md | A hard constraint Claude respects |
| 16 | 06 Skills | `SKILL.md` | Showing the changelog skill |
| 17 | 06 Skills | `/changelog` | Running the skill |
| 18 | 07 Subagents | `.claude/agents/` | Showing the frontend, backend and database subagents |
| 19 | 07 Subagents | subagents | Reviewing search with three subagents in parallel |
| 20 | 08 MCP | `claude mcp add` | Connecting GitHub |
| 21 | 08 MCP | `/mcp` | Fixing the discount bug straight from a GitHub issue, then reviewing it |

Demo 21 is also the opening "where we're heading" clip.

## One-time setup

1. **Install VHS:** `brew install vhs`. Demo 08 also needs `nano` (it's the editor Ctrl+G opens): it ships with macOS, or `brew install nano`.
2. **Check Claude Code is signed in:** run `claude` once in any folder.
3. **Create the two GitHub issues** that demo 21 reads (from the repo root):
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
./demos/record-all.sh      # then record everything (around an hour)
```

Clips land in `demos/out/` as `01-setup-permissions.mp4`, `02-orient.mp4` and so on, one per **DEMO** slide (that folder is git-ignored).

How it works:
- The script copies the repo to a temporary folder and records there, so your working tree is never touched.
- `demos/assets/settings.local.json` pre-approves file edits, `npm test`, read-only git commands and the GitHub MCP tools, so no take stalls on a permission prompt. Nothing else is pre-approved. Demo 01 adds a project `.claude/settings.json` on camera (allow `npm test`, deny `git push`), and it stays for the rest of the story.
- After each demo, VHS commits the result off camera, so the next demo starts where the story left off. Demo 12 is thrown away with `git reset --hard`, because its point is the "before". Demos 15 and 19 throw away any edits too.
- Some demos copy files from `demos/assets/` off camera: the failing cart stock tests (demo 10), the changelog skill (demo 16) and the three subagents (demo 18).
- `claude -c` continues the previous session for demos 04 to 06 (real history to inspect, compact and clear), 08 and 09 (the plan from demo 07) and 11 (rewinding demo 10's change).

## If a take goes wrong

- **Demo 10: Claude fixes the code properly instead of taking the shortcut.** That happens: Claude won't always take the bait. The clip still works as "read the diff". Record demo 10 again for a near-miss, or keep it and make demo 11 about reading a good diff.
- **Demos 08 and 11 press keys in menus** (`Ctrl+G` in the plan approval menu, `Enter` in `/rewind`). If a menu looks different in your Claude Code version, adjust the key presses in the tape. Each tape's header says what it expects.

- **The clip ends while Claude is still working:** open the demo's `.tape` file in `demos/tapes/`, increase the `Sleep` after the prompt, and record again.
- **Long pauses:** that's expected, since Claude's speed varies. Trim the clips, or send them to me and I'll trim them and drop them into the deck.
- **Re-recording one demo:** `./demos/record-all.sh 05` records only demo 05, but in a fresh copy of the repo, so demos that depend on earlier ones (04 to 11, 14 to 21) look different. Recording everything again is the most reliable fix.

## Recording by hand instead

Each tape file is readable: the `Type` lines are exactly what to type. You can follow them in your own terminal while recording with QuickTime or `Cmd+Shift+5`.
