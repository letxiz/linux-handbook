# Conditionals in Bash

Conditionals are used to make decisions in Bash scripts.

They allow the system to execute different commands depending on a condition.

Think of it like this:

If something happens,
then do this.

## Basic `if` Structure

```bash
if [ condition ]
then
	command
fi
```

## Simple Example

```bash
if [ 5 -gt 3 ]
then
	echo "True"
fi
```

Explanation:

- `5 -gt 3`: checks whether 5 is greater than 3
- `echo`: prints a message
- `fi`: closes the `if` block

## Common Comparisons

| Operator | Meaning |
| --- | --- |
| `-eq` | equal to |
| `-ne` | not equal to |
| `-gt` | greater than |
| `-lt` | less than |
| `-ge` | greater than or equal to |
| `-le` | less than or equal to |

## Examples

Equal:

```bash
if [ 10 -eq 10 ]
then
	echo "Equal"
fi
```

Greater than:

```bash
if [ 20 -gt 10 ]
then
	echo "Greater"
fi
```

Different:

```bash
if [ 5 -ne 3 ]
then
	echo "Different"
fi
```

## `if` + `else`

`else` executes an alternative action when the condition is false.

```bash
if [ 5 -gt 10 ]
then
	echo "True"
else
	echo "False"
fi
```

## `if` + `elif`

Used for multiple conditions.

```bash
if [ "$age" -lt 18 ]
then
	echo "Minor"
elif [ "$age" -ge 18 ]
then
	echo "Adult"
fi
```

## Comparing Strings

Example:

```bash
name="Leticia"

if [ "$name" = "Leticia" ]
then
	echo "Correct"
fi
```

## Receiving Input with `read`

```bash
read age

if [ "$age" -ge 18 ]
then
	echo "Adult"
else
	echo "Minor"
fi
```

## Important Concepts

- `if` creates conditions
- `then` executes commands
- `else` executes an alternative
- `elif` adds multiple conditions
- `fi` closes the block

## Quick Summary

- `if` = condition
- `then` = execute action
- `else` = alternative
- `elif` = new condition
- `fi` = end of `if`

## Real-World Applications

Conditionals are widely used in:

- automation
- server scripts
- user validation
- backups
- monitoring
- deployments
- DevOps workflows

## Simple Real-World Example

```bash
#!/bin/bash

read password

if [ "$password" = "linux123" ]
then
	echo "Access granted"
else
	echo "Access denied"
fi
```

This creates a simple validation flow using a condition.
