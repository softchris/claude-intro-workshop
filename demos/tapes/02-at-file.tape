# Fixing the £50 free-shipping bug
# Generated for the "Claude Code in 30 minutes" deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/02-at-file.mp4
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
Type "A £50.00 cart is charged £4.95 shipping, but shipping should be free from £50. Look at @server/src/pricing.js, fix it and add a test."
Sleep 800ms
Enter
Sleep 120s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git add -A && git commit -qm 'Fix free shipping for orders of exactly £50'"
Enter
Sleep 2s
