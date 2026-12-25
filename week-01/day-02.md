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

## System calls (strace)
| Command or call | Meaning | Takeaway |
|---|---|---|
| `strace -o /tmp/ls.txt ls` | Record the system calls of `ls` | Programs ask the kernel for everything |
| `execve` | Load a program into a process | This is exec |
| `openat` | Open a file or folder | |
| `getdents64` | Get the names inside a folder | |
| `write(1, ...)` | Print to the screen | |
| `ls -a` | Show all entries | Understood: includes hidden (dot) files |
Why Linux is so widely used
Free and open source: anyone can read, change and share the code.
Reliable: servers can run for long periods without restarting.
Easy to automate: almost everything can be done by command, so also by script.
Flexible: it runs on tiny devices, Android phones (which use the Linux kernel), most cloud servers and supercomputers.

## File permissions
| Command | Meaning | Takeaway |
|---|---|---|
| `ls -l` | Show permissions | Order: owner, group, others |
| `chmod u+x` | Add execute for the owner | Only the owner changes |
| `chmod u-wx` | Remove write and execute | `cat` still works with `r` |
| `chmod u-r+x` | Remove read, add execute | A script needs `r` and `x` to run |
