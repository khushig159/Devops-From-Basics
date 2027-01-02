# Week 2, Day 1 (2 Jan 2027): Memory

| Command | What it does |
|---|---|
| `free -h` | Shows RAM and swap in readable units |
| `dd if=/dev/zero of=big bs=1M count=1024` | Writes a 1 GiB file of zeros (`if` input, `of` output, `bs` block size, `count` blocks) |
| `rm big` | Deletes the file |

| Column | Meaning |
|---|---|
| `used` | Memory in use by programs and the system |
| `free` | Not used for anything |
| `buff/cache` | Recently used file data kept in RAM |
| `available` | What programs could get, including releasable cache |

## What I saw
- `free` fell from 6.3 to 5.3 GiB, `buff/cache` rose from 2.5 to 3.5 GiB
- `available` stayed at 8.6 GiB
- Low `free` alone does not mean out of memory
