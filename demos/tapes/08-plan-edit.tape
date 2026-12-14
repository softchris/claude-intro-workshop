# Editing the plan before approving
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Continues the planning session from demo 07 with claude -c. Ends after the edit,
# without approving, so demo 09 can build it tests-first.
# If Ctrl+G doesn't open the plan in your Claude Code version, replace those steps with
# a typed follow-up: "Add to the plan: no new dependencies, keep filtering server-side."

Output demo-out/08-plan-edit.mp4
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
Type "export PS1='brew-and-co $ ' EDITOR=nano && clear"
Enter
Sleep 500ms
Show
Sleep 1s

Type "claude -c"
Sleep 500ms
Enter
Sleep 5s
Shift+Tab
Sleep 1s
Shift+Tab
Sleep 1s
Type "Show me the plan again so I can review it before approving."
Sleep 800ms
Enter
Sleep 60s
# The plan approval menu is open. Ctrl+G opens the plan in $EDITOR (nano here).
Ctrl+G
Sleep 3s
Type "Constraints: no new dependencies. Keep filtering server-side."
Sleep 300ms
Enter
Sleep 1s
Ctrl+O
Sleep 500ms
Enter
Sleep 500ms
Ctrl+X
Sleep 5s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
