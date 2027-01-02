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

## Memory speeds (rough)
CPU cache 1 ns, RAM 100 ns, SSD 100 us, hard disk 10 ms

## vmstat 1 5 (every 1 second, 5 times)
- r: tasks running or waiting for CPU. b: blocked, usually on disk
- si/so: swap in/out (constantly above 0 = thrashing)
- id: CPU idle %. wa: CPU waiting for disk %
- `ps aux --sort=-%mem | head` : top memory users

## df vs du
- df: space used on the whole disk. du: adds up visible files
- A deleted file still open by a program uses space: df counts it, du does not
- `dd if=/dev/zero of=big.log bs=1M count=500` : make a 500 MB file
- `sleep 600 < big.log &` : hold the file open in the background
- `df -BM .` / `du -sh .` : disk used in MB / size of this folder
- `rm big.log` : delete the file's name
- `ls -l /proc/PID/fd` : files a program has open (look for "deleted")
- `ps -p PID` : is it still running
- `kill PID` : ask it to stop, which frees the space

## SadServers: Bata (find a word in /proc/sys)
- `grep --help | grep -i recurs` : find the option for searching folders
- `grep -i -r "secret:" /proc/sys` : -i ignore capitals, -r search folders inside folders
- `2>/dev/null` : hide error messages
- `echo "word" > file` : write a word into a file
- `md5sum file` : fingerprint of a file, to check it is exact
- Permission denied: my user had no read permission on those files

## SadServers: Oaxaca (close a file without killing the process)
- `lsof file` : which process has the file open (PID and file descriptor)
- `echo $$` : my shell's PID (it was the same one)
- `exec 77>&-` : close file descriptor 77 in the current shell
- Must be a builtin, because a child process cannot close its parent's files
- Mistake: `77>$-` expanded to `77> himBHs` and gave Permission denied

## SadServers: Manhattan (Postgres would not start)
- Symptom: could not insert a row
- `postgresql` unit showed active (exited): only a wrapper running /bin/true
- `systemctl status postgresql@14-main --no-pager` : the real service, failed
- `journalctl -u postgresql@14-main --no-pager | tail -20` : data directory is /opt/pgdata/main
- `df -h` : /opt/pgdata was 100% full
- `ls -lah` and `du -sh /opt/pgdata/*` : large .bk files filled the disk
- `lsof file` : checked nothing was using them
- `rm` with exact file names (ask the owner first in a real job)
- `systemctl restart postgresql@14-main`, then the test insert returned INSERT 0 1
- Prevention: keep backups on another disk, delete old ones, alert at 80% disk
