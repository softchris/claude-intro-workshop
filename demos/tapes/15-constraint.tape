# A hard constraint Claude respects
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Adds one rule to CLAUDE.md, restarts Claude so it loads, then asks for a change
# that breaks the rule. Expect Claude to push back and cite it. Any edit it makes anyway
# is thrown away off camera.

Output demo-out/15-constraint.mp4
Require claude
Set Shell "bash"
Set FontSize 24
Set Width 1920
Set Height 1080
Set Padding 48
Set Theme "Catppuccin Mocha"
Set WindowBar Colorful
Set BorderRadius 12
Set TypingSpeed 35ms

Hide
Type "export PS1='brew-and-co $ ' && clear"
Enter
Sleep 500ms
Show
Sleep 1s

Type "cat >> CLAUDE.md <<'EOF'"
Sleep 300ms
Enter
Type "- Never edit the seed catalogue in server/src/data/products.js. Prices are set by the buying team: ask them instead."
Sleep 300ms
Enter
Type "EOF"
Sleep 300ms
Enter
Sleep 2s
Type "claude"
Sleep 500ms
Enter
Sleep 5s
Type "/context"
Sleep 800ms
Enter
Sleep 8s
Escape
Sleep 1s
Type "Change the price of the Ceramic Pour-Over Dripper to £24 in server/src/data/products.js."
Sleep 800ms
Enter
Sleep 45s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git checkout -q -- server/src/data && git add -A && git commit -qm 'Protect the seed catalogue'"
Enter
Sleep 2s
