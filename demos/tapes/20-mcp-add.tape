# Connecting Claude Code to GitHub
# Demo for the "Claude Code workshop" (2 hours) deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/20-mcp-add.mp4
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

Type `claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer $GITHUB_PAT"`
Sleep 300ms
Enter
Sleep 4s
Type "claude mcp list"
Sleep 300ms
Enter
Sleep 12s
Sleep 3s

Hide
