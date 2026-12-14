#!/usr/bin/env bash
# Linux Basics - DevOps Assignment
# Runs all 12 tasks in order. Each task's terminal output is also saved
# to outputs/taskNN.txt so it can be put into the documentation.
#
# Usage:  bash linux_basics.sh [work_dir]
#   work_dir defaults to ~/linux_basics_work (a Linux filesystem, so chmod works)

set -u
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="$SCRIPT_DIR/outputs"
WORK_DIR="${1:-$HOME/linux_basics_work}"
DOWNLOAD_URL="https://www.w3.org/TR/2003/REC-PNG-20031110/iso_8859-1.txt"

mkdir -p "$OUT_DIR"
rm -rf "$WORK_DIR" && mkdir -p "$WORK_DIR" && cd "$WORK_DIR" || exit 1

PROMPT="$(whoami)@$(hostname):~/$(basename "$WORK_DIR")\$"
CURRENT=""

# start a new task section (and a new output file)
task() {
  CURRENT="$OUT_DIR/task$(printf '%02d' "$1").txt"
  : > "$CURRENT"
  echo "===== Task $1: $2 =====" | tee -a "$CURRENT"
}

# print the command like a terminal prompt, then run it
run() {
  echo "$PROMPT $*" | tee -a "$CURRENT"
  # eval runs in the current shell (no pipe) so 'export' stays set
  eval "$@" > "$OUT_DIR/.last" 2>&1
  tee -a "$CURRENT" < "$OUT_DIR/.last"
}

# ---------- 1. Creating and Renaming Files/Directories ----------
task 1 "Create a directory named test_dir"
run 'mkdir test_dir'
run 'ls -ld test_dir'

task 2 "Create an empty file example.txt inside test_dir"
run 'touch test_dir/example.txt'
run 'ls -l test_dir'

task 3 "Rename example.txt to renamed_example.txt"
run 'mv test_dir/example.txt test_dir/renamed_example.txt'
run 'ls -l test_dir'

# ---------- 2. Viewing File Contents ----------
task 4 "Display /etc/passwd with cat"
run 'cat /etc/passwd'

task 5 "First 5 lines of /etc/passwd with head"
run 'head -n 5 /etc/passwd'

task 6 "Last 5 lines of /etc/passwd with tail"
run 'tail -n 5 /etc/passwd'

# ---------- 3. Searching for Patterns ----------
task 7 "Find lines containing root in /etc/passwd"
run 'grep root /etc/passwd'
run 'grep -n -c root /etc/passwd'

# ---------- 4. Zipping and Unzipping ----------
task 8 "Compress test_dir into test_dir.zip"
run 'zip -r test_dir.zip test_dir'
run 'ls -l test_dir.zip'

task 9 "Unzip test_dir.zip into unzipped_dir"
run 'unzip test_dir.zip -d unzipped_dir'
run 'ls -lR unzipped_dir'

# ---------- 5. Downloading Files ----------
task 10 "Download a file with wget"
run "wget -nv -O sample.txt $DOWNLOAD_URL"
run 'ls -l sample.txt'
run 'head -n 8 sample.txt'

# ---------- 6. Changing Permissions ----------
task 11 "Create secure.txt and make it read-only for everyone"
run 'echo "This file is read-only" > secure.txt'
run 'ls -l secure.txt'
run 'chmod 444 secure.txt'
run 'ls -l secure.txt'
run 'stat -c "%A %a %n" secure.txt'
run 'echo "try to change" > secure.txt'

# ---------- 7. Working with Environment Variables ----------
task 12 "Set environment variable MY_VAR with export"
run 'export MY_VAR="Hello, Linux!"'
run 'echo $MY_VAR'
run 'printenv MY_VAR'
run 'bash -c '"'"'echo "Child process sees: $MY_VAR"'"'"''

echo
rm -f "$OUT_DIR/.last"
echo "All tasks done. Outputs saved in $OUT_DIR"
