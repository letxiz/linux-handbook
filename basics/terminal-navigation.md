# Terminal Navigation

This page focuses on the practical commands used to move around the Linux filesystem and work comfortably in the terminal.

## 1. Current Location

### `pwd`

Prints the current working directory.

```bash
pwd
```

Use it whenever you want to confirm where you are in the filesystem.

## 2. Listing Files and Directories

### `ls`

Lists the contents of the current directory.

```bash

ls
ls -a
ls -l
```

Common options:

- `-a` includes hidden files
- `-l` shows a detailed listing

Hidden files start with `.` and are not shown by default.

Example:

```bash
touch .env
ls
ls -a
```

## 3. Changing Directories

### `cd`

Moves you between directories.

```bash
cd /etc
cd ..
cd ~
cd project-folder
```

Use these patterns:

- Absolute path: `cd /etc`
- Parent directory: `cd ..`
- Home directory: `cd ~`
- Relative path: `cd project-folder`

## 4. Creating Practice Space

### `mkdir`

Creates directories.

```bash
mkdir practice
mkdir docs
```

### `touch`

Creates empty files.

```bash
touch notes.txt
touch file1.txt
touch .hidden.txt
```

## 5. Clearing the Terminal

### `clear`

Clears the visible terminal output so you can start with a clean screen.

```bash
clear
```

## 6. Navigation Workflows

### Explore a directory

```bash
pwd
ls
cd docs
pwd
ls -a
```

### Create a workspace and move into it

```bash
mkdir linux-practice
cd linux-practice
pwd
```

### Create nested directories while moving through them

```bash
mkdir practice
cd practice
mkdir docs
cd docs
pwd
cd ..
```

## 7. Example Session

Run these commands in order:

```bash
pwd
mkdir linux-practice
cd linux-practice
touch file1.txt
touch .hidden.txt
ls
ls -a
ls -l
mkdir src
cd src
pwd
cd ..
clear
```

What this shows:

- `pwd` confirms your location
- `mkdir` creates a working directory
- `touch` creates files to practice with
- `ls` and `ls -a` show visible and hidden content
- `cd` moves through the directory tree
- `clear` resets the screen for the next step
