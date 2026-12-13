# Off-camera warm-up: starts Claude once so the "trust this folder" prompt
# is answered before the real recordings begin. Its output is thrown away.
Output demo-out/00-warmup.gif
Require claude
Set Shell "bash"
Hide
Type "claude"
Enter
Sleep 6s
Enter
Sleep 4s
Ctrl+C
Sleep 500ms
Ctrl+C
Sleep 1s
