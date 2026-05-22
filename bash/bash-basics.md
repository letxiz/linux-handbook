# Bash Basics

Bash is one of the most important components of Linux.

It is used to:

- run commands
- automate tasks
- create scripts
- manage systems

Learning Bash is essential for:

- Linux
- System Administration
- DevOps
- automation
- servers

---

# 1. What Is Bash?

Bash stands for:

```text
Bourne Again Shell
```

It is a Linux shell.

A shell is the program responsible for:

- interpreting commands
- executing actions on the system
- connecting the user to the operating system

---

# 2. Terminal vs Shell

## Terminal

It is the interface where you type commands.

---

## Shell

It is the interpreter that executes the commands you type.

---

# Simple Summary

```text
Terminal = interface
Shell = command interpreter
Bash = a Linux shell
```

---

# 3. Checking the Current Shell

Command:

```bash
echo $SHELL
```

Example output:

```bash
/bin/bash
```

---

# 4. Running Commands

Bash executes commands typed in the terminal.

Example:

```bash
pwd
ls
whoami
```

Each command performs an action on the system.

---

# 5. The `echo` Command

`echo` displays messages in the terminal.

Example:

```bash
echo "Hello Linux"
```

Output:

```text
Hello Linux
```

---

# 6. Variables

Variables store temporary values.

Example:

```bash
name="Leticia"
```

To access the value:

```bash
echo $name
```

Output:

```text
Leticia
```

---

# 7. User Input (`read`)

The `read` command receives information typed by the user.

Example:

```bash
read name
echo $name
```

Bash stores the typed value in the `name` variable.

---

# 8. Bash Scripts

A Bash script is a file containing multiple commands.

Example:

```bash
#!/bin/bash

echo "Starting script"
pwd
whoami
```

---

# 9. Shebang (`#!/bin/bash`)

The first line of the script:

```bash
#!/bin/bash
```

tells the system that the script must be executed using Bash.

---

# 10. Running Scripts

First:

```bash
chmod +x script.sh
```

Then:

```bash
./script.sh
```

---

# 11. Conditional Structures (`if`)

They allow you to make decisions.

Example:

```bash
if [ 5 -gt 3 ]
then
	echo "True"
fi
```

---

# 12. Loops

Loops are used for repetition.

Example:

```bash
for i in 1 2 3
do
	echo $i
done
```

Output:

```text
1
2
3
```

---

# 13. Important Concepts

- Bash is a Linux shell
- Scripts automate tasks
- Variables store data
- `echo` displays messages
- `read` receives input
- `if` creates conditions
- Loops execute repetitions

---

# 14. Real-World Bash Applications

Bash is widely used for:

- server automation
- backups
- deployments
- monitoring
- Linux administration
- DevOps scripts
- scheduled tasks with cron

---

# 15. Final Summary

Bash is one of the most important tools in the Linux ecosystem.

Learning Bash allows you to:

- automate tasks
- manage systems
- create scripts
- work with servers
- grow into DevOps and infrastructure roles
