# Rewind, then correct with specifics
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Continues demo 10 with claude -c. If the /rewind menu differs in your version,
# adjust the Enter presses. Off camera, the tests are restored from git before committing,
# so later demos start from a clean state whatever happened.

Output demo-out/11-rewind.mp4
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

Type "claude -c"
Sleep 500ms
Enter
Sleep 5s
# /rewind lists earlier prompts. The newest is selected: Enter picks it,
# then Enter again restores code and conversation (the first option).
Type "/rewind"
Sleep 800ms
Enter
Sleep 3s
Enter
Sleep 2s
Enter
Sleep 4s
Type "Fix the stock check in @server/src/routes/cart.js so the cart tests pass. Don't touch the tests."
Sleep 800ms
Enter
Sleep 120s
Sleep 3s

Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "npm test"
Sleep 300ms
Enter
Sleep 10s
Sleep 3s

Hide
Type "git checkout HEAD -- server/test && git add -A && git commit -qm 'Check stock when pricing a cart'"
Enter
Sleep 2s
