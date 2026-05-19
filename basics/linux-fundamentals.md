# Linux Fundamentals

Linux is an open-source operating system used on servers, desktops, cloud platforms, and embedded devices. It is known for stability, security, and strong command-line tools. Learning basic Linux commands helps you work faster and understand modern development environments.

## 1. Terminal Basics

The terminal is a text-based interface where you run commands.

- A **command** is an instruction (for example, `ls`).
- A **path** is a location in the file system (for example, `/home/user/projects`).
- Linux is **case-sensitive** (`File.txt` and `file.txt` are different).

Basic command pattern:

```bash
command [options] [arguments]
```

Example:

```bash
ls -l /home
```

## 2. Navigation Commands

### `pwd` (print working directory)

Shows your current location.

```bash
pwd
```

### `ls` (list files and directories)

Lists content in the current directory.

```bash
ls
ls -a      # include hidden files
ls -l      # detailed list format
```

### `cd` (change directory)

Moves you between directories.

```bash
cd /etc            # absolute path
cd ..              # go up one level
cd ~               # go to home directory
cd project-folder  # relative path
```

## 3. File Operations

### Create an empty file with `touch`

```bash
touch notes.txt
```

### Write text with `echo`

```bash
echo "Linux is powerful"
```

### Save output using redirection `>`

`>` writes output to a file (and replaces existing content).

```bash
echo "First line" > notes.txt
```

### Hidden files

Files starting with `.` are hidden by default.

```bash
touch .env
ls        # .env is not shown
ls -a     # .env is shown
```

## 4. Working with Directories

Create and enter directories:

```bash
mkdir practice
cd practice
mkdir docs
cd docs
```

## 5. Understanding `ls -l` Output

Run:

```bash
ls -l
```

Example output:

```text
-rw-r--r-- 1 user user 1240 May 19 10:30 notes.txt
```

How to read it:

- `-rw-r--r--`: file type and permissions
	- first character: `-` file, `d` directory
	- next 9 characters: permissions for owner, group, others
- `1`: number of links
- `user`: file owner
- `user`: file group
- `1240`: file size in bytes
- `May 19 10:30`: last modified date/time
- `notes.txt`: file name

## 6. Quick Practice Session

Run these commands in order:

```bash
pwd
mkdir linux-practice
cd linux-practice
touch file1.txt
echo "Hello Linux" > file1.txt
touch .hidden.txt
ls
ls -a
ls -l
mkdir src
cd src
pwd
cd ..
```

What you should observe:

- `ls` shows normal files only.
- `ls -a` includes `.hidden.txt`.
- `ls -l` shows detailed metadata.
- `pwd` changes as you move with `cd`.
