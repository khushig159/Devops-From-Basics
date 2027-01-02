# Week 2, Day 2: Load average, swap, out-of-memory kill

## What I understood
- Load average = tasks running + waiting (including disk waits), averaged over 1, 5, 15 minutes.
- Compare load with number of CPUs. I have 8, so load 12 means about 4 are waiting.
- 1-min higher than 15-min: load rising. Lower: load falling.
- Swap = disk space used when RAM is full. Large but slow.
- A program can be killed for crossing its own limit (cgroup), even if the laptop has free RAM.

## Commands
- `for i in $(seq 12); do yes > /dev/null & done` : start 12 busy programs in the background
- `seq 12` : print numbers 1 to 12
- `yes > /dev/null` : print "y" forever and throw it away (uses CPU)
- `uptime` : time since boot, users, load average
- `pkill yes` : stop all programs named yes
- `pgrep yes` : list their process IDs (no output = none running)
- `free -h` : RAM and swap usage in readable units
- `sudo systemd-run --scope -p MemoryMax=200M -p MemorySwapMax=0 tail /dev/zero` : run a memory eater limited to 200 MB RAM and no swap
- `echo $?` : exit code of the last command
- `sudo dmesg | grep -iE "out of memory|oom-kill" | tail -5` : last 5 kernel messages about memory kills

## Evidence from the OOM kill
- Exit code 137 = 128 + 9 (SIGKILL)
- `task=tail,pid=51247` : who was killed
- `anon-rss:204288kB` : about 200 MB in use
- `CONSTRAINT_MEMCG` : the limit of its box (cgroup) was hit, not the whole laptop

## Safe Bash
- `set -e` : stop when a command fails
- `set -u` : stop on a variable that doesn't exist
- `set -o pipefail` : a pipe fails if any part of it fails (`set +o pipefail` switches it off)
- Without pipefail, only the last command in a pipe decides success

## Commands
- `folder="backup"` then `$folder` : store a value, then use it
- `sed -i '2i set -u' file` : insert a line as line 2
- `sed -i 's/old/new/' file` : replace text (first match on each line)
- `cat file` : show a file
- `echo $?` : exit code (0 = success)
- `cd folder` : change folder
- `pwd` : show current folder
- `wc -l` : count lines
- `x=$(command)` : save a command's output in a variable
- `nproc` : number of CPUs
- `cut -d ' ' -f1 /proc/loadavg` : 1-minute load
- `free -h | awk '/^Mem:/ {print $7}'` : available memory
- `cp source destination` : copy a file
- `bash script.sh` : run a script

## CPU scheduling
- The scheduler gives each task short turns on a CPU
- Niceness: -20 (highest priority) to 19 (lowest), default 0
- Result on one CPU: niceness 0 got 98.6%, niceness 19 got 1.4%
- `taskset -c 0 cmd` : run only on CPU 0
- `nice -n 19 cmd` : start with low priority
- `renice -n 19 -p PID` : change a running process
- `sleep 10` : wait 10 seconds
- `ps -o pid,ni,psr,%cpu,comm -C yes` : ID, niceness, CPU number, CPU share of `yes`

## Virtual memory
- Each process has its own virtual addresses and its own page table
- The page table translates virtual addresses to physical RAM
- Memory is managed in pages (usually 4 KB)
- Page fault: the page isn't ready, so the kernel pauses the process and fetches it
