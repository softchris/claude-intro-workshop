# Running the changelog skill
# Generated for the "Claude Code in 30 minutes" deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/11-skill-run.mp4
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
Type "/changelog"
Sleep 800ms
Enter
Sleep 75s
Sleep 3s

Hide
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 2s
Type "git add -A && git commit -qm 'Update changelog'"
Enter
Sleep 2s
