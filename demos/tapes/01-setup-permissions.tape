# Setting the rules before the first prompt
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.
#
# Creates a branch and a project .claude/settings.json: allow npm test, deny git push.
# Then shows the rules in /permissions and cycles modes with Shift+Tab.
# Every later demo runs on this branch.

Output demo-out/01-setup-permissions.mp4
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

Type "git switch -c workshop/demo"
Sleep 300ms
Enter
Sleep 1s
Type "cat > .claude/settings.json <<'EOF'"
Sleep 300ms
Enter
Type "{"
Sleep 300ms
Enter
Type `  "permissions": {`
Sleep 300ms
Enter
Type `    "allow": ["Bash(npm test:*)"],`
Sleep 300ms
Enter
Type `    "deny": ["Bash(git push:*)"]`
Sleep 300ms
Enter
Type "  }"
Sleep 300ms
Enter
Type "}"
Sleep 300ms
Enter
Type "EOF"
Sleep 300ms
Enter
Sleep 1s
Type "cat .claude/settings.json"
Sleep 300ms
Enter
Sleep 3s
Type "claude"
Sleep 500ms
Enter
Sleep 5s
Type "/permissions"
Sleep 800ms
Enter
Sleep 8s
Escape
Sleep 1s
Shift+Tab
Sleep 2s
Shift+Tab
Sleep 2s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git add -A && git commit -qm 'Add permission rules'"
Enter
Sleep 2s
