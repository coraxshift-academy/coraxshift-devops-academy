# The code for this course

Five scripts that do exactly what the classes describe. Copy them in, run them, read the output.

## Prerequisites

- A Linux terminal (Codespace, WSL2, or a VM)
- No extra packages needed

## Learning objectives

By the end of this folder you can:

1. Create a working folder tree from the command line.
2. Read and change file permissions with confidence.
3. Find a process that is eating CPU.
4. Check disk and memory before they become an outage.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | WSL2 or a Linux machine | A Codespace |
| Cost | $0 | $0 on the free tier |
| Commands | Identical | Identical |

## Step by step

### Step 1: Build your practice area

```bash
cd courses/01-linux-for-beginners/files
./scripts/01-setup-practice.sh
```

Expected output:

```text
== Creating /home/codespace/practice ==
== What is inside ==
total 8
drwxr-xr-x 2 codespace codespace 4096 logs
drwxr-xr-x 2 codespace codespace 4096 notes
drwxr-xr-x 2 codespace codespace 4096 scripts
```

### Step 2: Permissions

```bash
./scripts/02-permissions.sh
```

Expected output:

```text
== Default permissions ==
-rw-r--r-- 1 codespace codespace 30 hello.sh
== Make it executable (chmod +x) ==
-rwxr-xr-x 1 codespace codespace 30 hello.sh
== Numeric view (755 means owner rwx, group rx, others rx) ==
755 /home/codespace/practice/scripts/hello.sh
== Now run it ==
hello
```

### Step 3: Processes

```bash
./scripts/03-processes.sh
```

Expected output:

```text
== My processes ==
    PID    PPID %CPU %MEM COMMAND
      1       0  0.0  0.1 systemd
```

Your list will be longer. That is normal.

### Step 4: Disk and memory

```bash
./scripts/04-disk-memory.sh
```

Expected output:

```text
== Disk ==
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        32G  8.1G   23G  27% /
== Memory ==
              total        used        free
Mem:           7.8Gi       1.2Gi       5.9Gi
```

### Step 5: Break it on purpose

Run the permission script twice, then remove the execute bit and run the file directly:

```bash
chmod -x ~/practice/scripts/hello.sh
~/practice/scripts/hello.sh
```

Expected output:

```text
bash: /home/codespace/practice/scripts/hello.sh: Permission denied
```

That message is the most common Linux error there is. Now you know what it means.

## Cleanup

```bash
./scripts/05-cleanup.sh
```

Expected output:

```text
== Removing /home/codespace/practice ==
removed
```

## What you learned

1. `mkdir -p` creates a folder and any parents in one go.
2. `ls -l` shows permissions; `stat -c "%a"` shows them as numbers.
3. `chmod +x` makes a file runnable; removing it gives Permission denied.
4. `ps` with `--sort=-pcpu` finds the CPU hog in one line.
5. `df -h` and `free -h` are the first two commands to run when a server misbehaves.
