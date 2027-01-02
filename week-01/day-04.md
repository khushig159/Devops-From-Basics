# Day 4 (2 Jan 2027): systemd and services

## Ideas
- Service: a program that runs in the background without a terminal
- systemd: the first process (PID 1); starts and watches services
- systemctl: the command used to give systemd instructions
- Unit file: tells systemd how to run a service (`/etc/systemd/system/`)

## Checking systemd
| Command | What it does |
|---|---|
| `ps -p 1` | Shows process 1 (showed `systemd`) |
| `systemctl is-system-running` | Shows system state (`running`) |

## The script: ~/lab/heartbeat.sh
```bash
#!/bin/bash
while true; do      # repeat forever
  echo "alive"      # print a line
  sleep 5           # wait 5 seconds
done
```
`chmod +x` makes it executable.

## The unit file: heartbeat.service
```ini
[Unit]
Description=My heartbeat service

[Service]
ExecStart=/home/khushi/lab/heartbeat.sh
User=khushi
Restart=always

[Install]
WantedBy=multi-user.target
```
| Line | Meaning |
|---|---|
| `ExecStart` | Program to run (full path) |
| `User` | User it runs as |
| `Restart=always` | Start it again if it exits or crashes |
| `WantedBy` | When enabled, start during normal boot |

## Commands
| Command | What it does |
|---|---|
| `mkdir -p ~/lab` | Create the folder if missing |
| `cat > file <<'EOF'` | Write the following lines into a file |
| `sudo tee file > /dev/null` | Write a root-owned file without echoing it |
| `systemctl daemon-reload` | Reload unit files after a change |
| `systemctl enable --now NAME` | Start now and at every boot |
| `systemctl start NAME` | Start now |
| `systemctl stop NAME` | Stop |
| `systemctl restart NAME` | Stop, then start |
| `systemctl status NAME` | State, PID and recent log lines |
| `systemctl cat NAME` | Show the unit file in use |
| `journalctl -u NAME -n 20` | Last 20 log lines of a service |
| `--no-pager` | Print directly, no viewer (`q` quits the viewer) |
| `kill -9 PID` | Force a process to end, like a crash |
| `sleep 2` | Wait 2 seconds |

## What I saw
- `kill -9 39254`: log showed `status=9/KILL`
- systemd restarted the service in about 1 second, new PID 39417

## Fault-finding test (break.sh)
| Part | What it does |
|---|---|
| `RANDOM % 3` | Random number: 0, 1 or 2 |
| `case ... esac` | Runs the line matching that number |
| `chmod -x` | Fault: removes execute permission |
| `sed -i 's/old/new/' file` | Edits the file itself; faults change `User` or `ExecStart` |
| `sudo bash break.sh` | Runs the script as root |

## Faults I debugged
| Log showed | Cause | Fix |
|---|---|---|
| `status=203/EXEC` | `ExecStart` pointed to `heartbeet.sh` (typo) | Correct the path |
| `status=217/USER` | `User=khushii`, no such user | Correct the user name |

## Commands used to fix
| Command | What it does |
|---|---|
| `sed -i 's/old/new/' file` | Replaces text inside the file |
| `systemctl daemon-reload` | Rereads unit files |
| `systemctl reset-failed NAME` | Clears the failed state and restart limit |
| `systemctl restart NAME` | Starts the service again |
| `systemctl is-active NAME` | Prints `active` or `failed` |
| `id NAME` | Checks whether a user exists |
