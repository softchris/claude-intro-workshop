# Compacting, then carrying on
# Generated for the "Claude Code in 30 minutes" deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/05-compact.mp4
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
Type "/compact keep the search feature decisions"
Sleep 800ms
Enter
Sleep 60s
Type "/context"
Sleep 800ms
Enter
Sleep 8s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
