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
