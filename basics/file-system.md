# File System (Filesystem)

This page explains how Linux organizes files and directories within the system.

In Linux, everything is part of a single hierarchical structure that starts at `/`, known as the root directory.

---

## 1. What Is the Filesystem?

The filesystem is how Linux organizes:

- files
- directories
- devices
- system data

Everything is stored inside a directory tree.

---

## 2. Root Directory (`/`)

The root directory is the starting point of the Linux filesystem.

```text
/
```

All other directories exist inside it.

---

## 3. Basic Linux Structure

Example:

```text
/home/leticia/projects
```

Structure:

- `/` -> system root
- `home` -> users' directory
- `leticia` -> user directory
- `projects` -> folder created by the user

---

## 4. Important Directories

### `/home`

Stores user directories.

Example:

```text
/home/leticia
```

It is the user's main workspace.

---

### `/etc`

Contains system configuration files.

Examples:

- network configurations
- service configurations
- system configurations

---

### `/var`

Stores variable system data.

Examples:

- logs
- cache
- queues
- temporary service data

---

### `/tmp`

Used for temporary files.

Its contents may be automatically removed by the system.

---

### `/usr`

Contains installed programs, libraries, and tools.

---

### Other Common Directories

### `/bin`

Stores essential commands available to all users.

Examples:

- `ls`
- `cp`
- `mv`

---

### `/sbin`

Stores system administration commands, usually used by administrators.

---

### `/lib`

Contains essential libraries used by programs in `/bin` and `/sbin`.

---

### `/proc`

It is a virtual filesystem with information about processes and the kernel.

Examples:

- process status
- CPU and memory information

---

### `/dev`

Represents devices as files (disks, terminals, USB devices, etc.).

---

## 5. Paths

A path represents the location of a file or directory.

Example:

```text
/home/leticia/file.txt
```

---

## 6. Absolute vs Relative Path

### Absolute Path

Starts from the root `/`.

Example:

```text
/home/leticia/projects
```

---

### Relative Path

Depends on the current directory.

Example:

```text
projects/file.txt
```

---

## 7. Navigating the Filesystem

Common commands:

```bash
pwd
ls
cd
```

Example:

```bash
cd /home
ls
cd leticia
pwd
```

---

## 8. Important Concepts

- Linux uses a single directory tree
- Everything starts at `/`
- Directories organize files and other directories
- Users usually work inside `/home`
- Important configurations are in `/etc`

---

## Summary

The Linux filesystem organizes all files and directories into a single hierarchical structure.

Understanding the filesystem structure is essential for:

- navigation
- administration
- automation
- server management
- troubleshooting
