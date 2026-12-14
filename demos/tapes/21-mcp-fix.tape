# Fixing a bug straight from a GitHub issue
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/21-mcp-fix.mp4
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
Type "/mcp"
Sleep 800ms
Enter
Sleep 4s
Escape
Sleep 1s
Type "Read the open GitHub issue about discount codes in this repo, fix it, add a test and update the changelog."
Sleep 800ms
Enter
Sleep 180s
Sleep 3s

# The chapter 04 habit, on camera: diff first, tests second.
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git --no-pager diff --stat && npm test"
Sleep 300ms
Enter
Sleep 12s
Sleep 3s

Hide
Type "git add -A && git commit -qm 'Fix discount codes applying to shipping'"
Enter
Sleep 2s
