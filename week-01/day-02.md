# Day 2 (25 Dec 2026): Processes

| Command | Meaning | Takeaway |
|---|---|---|
| `bash -c 'echo $$'` | Run a command in a new child bash | Understood: the child gets a different PID, the parent keeps its own |
| `bash -c 'cd /tmp'` | Change folder inside a child | The parent's folder does not change |
| `pwd` | Print the current folder | |
| `type cd` | Show what bash will do with a name | `cd` is a shell builtin |
| `type ls` | Same, for `ls` | `ls` is an alias for `ls --color=auto`, and runs a program |
| `type pwd` | Same, for `pwd` | Understood: `pwd` is a builtin |

## To revise
- Why `cd` has to be a builtin
- fork, exec, wait

## Process tree
| Command | Meaning | Takeaway |
|---|---|---|
| `sleep 100 &` | Run a command in the background | The prompt returns immediately |
| `ps -f` | List processes with PID and PPID | PPID is the parent's PID |
| `ps -f --forest` | Show them as a tree | bash > bash > ps |
| `exit` | Close the current shell | Returns to the parent shell |
