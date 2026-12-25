Day 1 (25 Dec 2026)

| Command | Meaning | Takeaway |
|---|---|---|
| `uname -r` | Show kernel version | WSL2 runs a real Linux kernel |
| `echo $$` | Print this shell's PID | Each terminal has its own bash process |
| `ps -p $$` | Show that process | The shell is a normal program |
| `free -h` | Show memory use | Linux command; fails in PowerShell |
| `wsl --shutdown` | Stop WSL | Needed to apply `.wslconfig` changes |
| `x=ls` | Store text in a variable | Understood: x now holds `ls` |
| `$x` | Use the variable | Understood: it runs `ls` |
| `'$x'` | Literal text | Single quotes stop expansion |
| `ls` | List files and directories | |
| `cd` | Change directory | The folder must already exist |
| `gh auth login` | Log in to GitHub | Logging in does not download a repo |
| `gh repo clone` | Download a repo | Creates the local folder |
| `git add` | Select changes | |
| `git commit` | Save a snapshot locally | |
| `git push` | Upload commits to GitHub | |
