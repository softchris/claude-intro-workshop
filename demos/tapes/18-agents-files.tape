# Meet the team: three subagent files
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Copies the three subagents from demos/assets/agents/ off camera, then shows them.

Output demo-out/18-agents-files.mp4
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
Type "mkdir -p .claude/agents && cp .demo-assets/agents/*.md .claude/agents/ && clear"
Enter
Sleep 2s
Show
Sleep 1s
Type "ls .claude/agents/"
Sleep 300ms
Enter
Sleep 2s
Type "cat .claude/agents/database.md"
Sleep 300ms
Enter
Sleep 10s
Sleep 3s

Hide
Type "git add -A && git commit -qm 'Add frontend, backend and database subagents'"
Enter
Sleep 2s
