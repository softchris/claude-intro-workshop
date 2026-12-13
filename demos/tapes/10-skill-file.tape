# A changelog skill in ten lines
# Generated for the "Claude Code in 30 minutes" deck. Run via demos/record-all.sh,
# which records inside a throwaway copy of the repo. Sleep values are estimates:
# if Claude is still working when a clip ends, raise the Sleep after the prompt.

Output demo-out/10-skill-file.mp4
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
Type "mkdir -p .claude/skills/changelog && cp .demo-assets/changelog-SKILL.md .claude/skills/changelog/SKILL.md && clear"
Enter
Sleep 1s
Show
Type "cat .claude/skills/changelog/SKILL.md"
Sleep 300ms
Enter
Sleep 8s
Sleep 3s

Hide
Type "git add -A && git commit -qm 'Add changelog skill'"
Enter
Sleep 2s
