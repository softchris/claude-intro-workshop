# No house rules yet: adding gift wrap
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/12-gift-wrap-before.mp4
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
Type "git reset --hard -q && git clean -fdq"
Enter
Sleep 2s
