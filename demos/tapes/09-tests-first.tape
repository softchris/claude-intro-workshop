# Tests first, then search
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Continues the session from demos 07 and 08 with claude -c.

Output demo-out/09-tests-first.mp4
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
Type "Go with the plan. Write the failing tests for ?q= and ?category= first. Run them. Don't implement yet."
Sleep 800ms
Enter
Sleep 90s
Type "Now implement until they pass. Then run the full suite."
Sleep 800ms
Enter
Sleep 240s
Sleep 3s

Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git --no-pager diff --stat"
Sleep 300ms
Enter
Sleep 5s
Sleep 3s

Hide
Type "git add -A && git commit -qm 'Add product search and category filter'"
Enter
Sleep 2s
