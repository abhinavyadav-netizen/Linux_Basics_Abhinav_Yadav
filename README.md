# Linux Basics — DevOps Assignment

**Name:** Abhinav Yadav

**GitHub:** https://github.com/abhinavyadav-netizen/Linux_Basics_Abhinav_Yadav

Practice of essential Linux command-line operations: file and directory management,
viewing files, searching, archiving, downloading, permissions and environment variables.

## Files

| Path | What it is |
|------|------------|
| `linux_basics.sh` | Script that runs all 12 tasks and saves the output of each one |
| `screenshots/` | Ubuntu terminal screenshots of all 12 tasks |
| `work_files/` | Files created by the tasks (test_dir, test_dir.zip, unzipped_dir, sample.txt, secure.txt) |
| `Linux_Basics_Abhinav_Yadav.docx` | Documentation: commands, explanations and screenshots |

## How to run

Tested on Ubuntu 24.04 (WSL2, Windows Terminal).

```bash
sudo apt-get install -y zip unzip wget   # if not already installed
bash linux_basics.sh                     # work files go to ~/linux_basics_work
```

## Tasks covered

| # | Task | Command |
|---|------|---------|
| 1 | Create directory `test_dir` | `mkdir test_dir` |
| 2 | Create empty `example.txt` inside it | `touch test_dir/example.txt` |
| 3 | Rename to `renamed_example.txt` | `mv test_dir/example.txt test_dir/renamed_example.txt` |
| 4 | Show `/etc/passwd` | `cat /etc/passwd` |
| 5 | First 5 lines | `head -n 5 /etc/passwd` |
| 6 | Last 5 lines | `tail -n 5 /etc/passwd` |
| 7 | Lines containing `root` | `grep root /etc/passwd` |
| 8 | Zip `test_dir` | `zip -r test_dir.zip test_dir` |
| 9 | Unzip into `unzipped_dir` | `unzip test_dir.zip -d unzipped_dir` |
| 10 | Download a file | `wget -O sample.txt <url>` |
| 11 | Read-only `secure.txt` | `chmod 444 secure.txt` |
| 12 | Environment variable | `export MY_VAR="Hello, Linux!"` |
