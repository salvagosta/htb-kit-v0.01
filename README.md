# htb-kit

Small Bash tools I write while studying on Hack The Box.

## newbox

Prepares the working folder for a new machine.

### Usage

```bash
bash newbox.sh <name> <IP>
```

Example:

```bash
bash newbox.sh blue 10.10.10.40
```

### What it does

1. Checks that it received two arguments and that the second looks like an IPv4 address.
2. Stops if the machine folder already exists, so nothing gets overwritten.
3. Creates this structure:

```
~/htb-machines/blue/
├── nmap/
├── loot/
├── exploit/
└── note.md
```

4. Writes the machine name and IP in `note.md`.
5. Tries to add the machine to `/etc/hosts`.

### Known limits

- Writing to `/etc/hosts` needs root permissions, which the script does not handle yet.
- The IP check only looks at the format: `999.999.999.999` is accepted.

## Legal

Only for Hack The Box and machines I am authorized to test.
