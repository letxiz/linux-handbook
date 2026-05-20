# Permissions

Linux permissions define who can access files and directories, and what actions they are allowed to perform.

They are a core part of Linux security and access control. By assigning permissions correctly, a system can protect data, limit unwanted changes, and control how users and services interact with files.

---

## 1. What Linux Permissions Are

In Linux, every file and directory has a permission set.

These permissions determine:

- who can read a file
- who can modify a file
- who can execute a file as a program
- who can enter or manage a directory

Permissions help Linux enforce basic security rules across users, groups, applications, and system processes.

In practical terms, permissions are important because they:

- protect sensitive files
- prevent accidental changes
- control shared access
- improve system security

---

## 2. Permission Types

Linux uses three basic permission types:

| Symbol | Name | Meaning for Files | Meaning for Directories |
| --- | --- | --- | --- |
| `r` | Read | View the contents of a file | List directory contents |
| `w` | Write | Modify or overwrite a file | Create, remove, or rename items inside the directory |
| `x` | Execute | Run the file as a program or script | Enter the directory with commands like `cd` |

### Practical Examples

- `r` on a file allows a user to open and read it
- `w` on a file allows a user to edit it
- `x` on a file allows a user to run it if it is executable
- `r` on a directory allows a user to view its contents
- `w` on a directory allows a user to add or remove files, depending on ownership and other rules
- `x` on a directory allows a user to access it

Example:

```bash
./script.sh
```

This command only works if the file has execute permission.

---

## 3. Viewing Permissions

The most common way to check permissions in Linux is with:

```bash
ls -l
```

This command shows a long listing format, including permissions, ownership, size, and modification time.

Example output:

```txt
-rw-r--r-- 1 leticia developers 1200 May 20 10:30 file.txt
```

Each part of the output has a meaning:

| Field | Example | Meaning |
| --- | --- | --- |
| Permission string | `-rw-r--r--` | File type and permissions |
| Link count | `1` | Number of hard links |
| Owner | `leticia` | User who owns the file |
| Group | `developers` | Group associated with the file |
| Size | `1200` | File size in bytes |
| Date | `May 20 10:30` | Last modification time |
| Name | `file.txt` | File name |

For beginners, the most important field is the first one, because it shows both the file type and the permission structure.

In practice, `ls -l` is useful when you want to:

- check whether a file is executable
- confirm who owns a file
- verify which group is assigned to it
- troubleshoot "permission denied" errors

---

## 4. Understanding Permission Structure

The permission string has 10 characters.

Example:

```txt
-rw-r--r--
```

Breakdown:

| Position | Example | Meaning |
| --- | --- | --- |
| 1 | `-` | File type |
| 2-4 | `rw-` | Owner permissions |
| 5-7 | `r--` | Group permissions |
| 8-10 | `r--` | Other users permissions |

### File Type

The first character shows whether the entry is a file or directory:

- `-` = regular file
- `d` = directory

Examples:

```txt
-rw-r--r--
drwxr-xr-x
```

### Owner, Group, and Others

Linux permissions are divided into three access classes:

- Owner: the user who owns the file
- Group: users who belong to the assigned group
- Others: all other users on the system

For `-rw-r--r--`:

- Owner can read and write
- Group can only read
- Others can only read

---

## 5. Using chmod

The `chmod` command changes file or directory permissions.

### Symbolic Mode

Example:

```bash
chmod +x script.sh
```

This adds execute permission to the file.

Common symbolic patterns:

- `chmod +x script.sh` adds execute permission
- `chmod -w file.txt` removes write permission
- `chmod u+x script.sh` adds execute permission for the owner only

### Numeric Mode

Example:

```bash
chmod 755 script.sh
```

Numeric permissions are based on these values:

- `4` = read
- `2` = write
- `1` = execute

The three digits represent:

- first digit: owner
- second digit: group
- third digit: others

| Numeric Mode | Meaning |
| --- | --- |
| `777` | Owner, group, and others can read, write, and execute |
| `755` | Owner can read, write, execute; group and others can read and execute |
| `644` | Owner can read and write; group and others can only read |

Examples:

```bash
chmod 777 shared-script.sh
chmod 755 deploy.sh
chmod 644 notes.txt
```

### Practical Guidance

- `777` is usually too permissive and should be avoided unless there is a very specific reason
- `755` is common for executable scripts and directories
- `644` is common for regular text files and configuration files that should not be executable

---

## 6. Using chown

The `chown` command changes file ownership.

Example:

```bash
chown user file.txt
```

This changes the owner of `file.txt` to `user`.

You can also change the owner and group together:

```bash
chown user:developers file.txt
```

Common use cases:

- fixing ownership after copying files with elevated privileges
- assigning files to the correct service account
- managing shared project directories

---

## 7. Important Concepts

### Root User

The `root` user is the superuser in Linux.

Root has broad control over the system and can usually bypass normal permission restrictions. Because of that, commands run as root must be used carefully.

### File Security

Permissions are one of the first layers of file security in Linux.

If permissions are too open, unauthorized users may read, change, or execute files. If permissions are too restrictive, legitimate users or services may stop working.

### Owner vs Group

The owner defines the main user responsible for the file.

The group makes it possible to share access with multiple users without assigning permissions individually to each one.

This is especially useful in team environments, shared servers, and application directories.

### Why Permissions Matter

Permissions matter because they:

- protect critical system files
- prevent accidental changes
- support multi-user environments
- reduce security risks
- control execution of scripts and programs

---

## 8. Summary

Linux permissions are essential for controlling access to files and directories.

They are a fundamental skill for:

- system administration
- server management
- automation
- DevOps workflows
- security

Understanding permissions helps you work more safely, troubleshoot access issues, and manage Linux systems with confidence.
