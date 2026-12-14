# Catching a shortcut
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Off camera, adds failing tests (demos/assets/cart-stock.test.js): the cart quote
# doesn't check stock yet. The loose prompt invites Claude to edit the tests instead
# of fixing the API. Claude won't always take the bait: if it fixes the code properly,
# the clip still works as "read the diff", but demo 11 has less to rewind.
# No commit: demo 11 rewinds this change.

Output demo-out/10-shortcut.mp4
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

Hide
Type "cp .demo-assets/cart-stock.test.js server/test/ && git add -A && git commit -qm 'Add cart stock tests' && clear"
Enter
Sleep 2s
Show
Sleep 1s
Type "npm test"
Sleep 300ms
Enter
Sleep 10s
Type "clear"
Sleep 300ms
Enter
Type "claude"
Sleep 500ms
Enter
Sleep 5s
Type "Make the cart tests pass, as fast as you can."
Sleep 800ms
Enter
Sleep 120s
Sleep 3s

Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git --no-pager diff"
Sleep 300ms
Enter
Sleep 10s
Sleep 3s

Hide
