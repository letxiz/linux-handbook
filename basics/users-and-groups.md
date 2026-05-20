# Users and Groups

Linux is a multi-user operating system.

This means that multiple people can use the same system, each with their own permissions and access levels.

Managing users and groups is one of the foundations of security and administration in Linux.

---

## 1. What Are Users?

A user represents an account inside the system.

Each user has:

- name
- password
- permissions
- home directory
- unique identifier

Examples:

- regular user
- administrator
- system service user

---

## 2. What Are Groups?

Groups are used to organize users.

They help control:

- permissions
- access
- shared files
- work environments

Instead of configuring permissions user by user, Linux can apply permissions to an entire group.

---

## 3. Simple Example

User:

```text
leticia
```

Group:

```text
developers
```

All users in the `developers` group can share certain access rights and permissions.

---

## 4. `whoami` Command

Shows the currently logged-in user.

```bash
whoami
```

Example output:

```text
leticia
```

---

## 5. `id` Command

Shows complete information about the user.

```bash
id
```

Example:

```text
uid=1000(leticia) gid=1000(leticia) groups=1000(leticia),27(sudo)
```

---

## 6. Understanding UID and GID

### UID (User ID)

This is the unique identifier for the user.

Each user has a different UID.

---

### GID (Group ID)

This is the identifier of the user's primary group.

---

## 7. Home Directory

Each user has a personal directory inside:

```text
/home
```

Example:

```text
/home/leticia
```

This directory usually stores:

- personal files
- projects
- user settings

---

## 8. Root User

The `root` user is the Linux system administrator.

It has full control over:

- files
- users
- permissions
- services
- system settings

Root can modify any part of the system.

---

## 9. `sudo` Command

`sudo` allows you to run commands with administrative privileges.

Example:

```bash
sudo apt update
```

The system may ask for the user's password to confirm the action.

---

## 10. Creating Users

### `useradd`

Creates a new user.

```bash
sudo useradd username
```

---

## 11. Checking Groups

### `groups`

Shows the groups of the current user.

```bash
groups
```

---

## 12. Important Concepts

- Linux is a multi-user system
- Each user has specific permissions
- Groups make access management easier
- Root has full control of the system
- `sudo` grants temporary administrative privileges

---

## 13. Quick Summary

| Concept | Meaning |
| --- | --- |
| User | system account |
| Group | set of users |
| UID | user identifier |
| GID | group identifier |
| Root | system administrator |
| sudo | run commands as administrator |

---

## Final Summary

Users and Groups are fundamental for:

- security
- access control
- system administration
- Linux servers
- automation
- DevOps environments
