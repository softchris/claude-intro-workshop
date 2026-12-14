# Adding house rules, then gift wrap again
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/14-house-rules.mp4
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
Type "## House rules"
Sleep 300ms
Enter
Type "- All money is integer pence. Never use floats. Display with formatPrice()."
Sleep 300ms
Enter
Type "- Discounts apply to products only, never shipping."
Sleep 300ms
Enter
Type "- Run npm test after every change. Add a test for every bug fix."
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
Type "Add an optional £3.50 gift wrap to the cart and checkout."
Sleep 800ms
Enter
Sleep 150s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git add -A && git commit -qm 'Add house rules and gift wrap'"
Enter
Sleep 2s
