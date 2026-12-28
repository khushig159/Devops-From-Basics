# Day 3 (28 Dec 2026): Users, groups and shared folders

| Command | Meaning | Takeaway |
|---|---|---|
| `useradd -m` | Create a user with a home folder | |
| `usermod -aG` | Add a user to a group | Keep the `-a` |
| `id` | Show a user's groups | |
| `chgrp` | Change a file's group | |
| `chmod 770` | Owner and group full access, others none | |
| `chmod g+s` | New files get the folder's group | Fixes shared-folder access |

## Bug I hit
ravi could not write to asha's file: its group was `asha`, not `devs`.
