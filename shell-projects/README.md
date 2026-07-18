# Shell Projects

A collection of simple, practical shell scripts for everyday system tasks.

## Scripts

| Script | Description |
|---|---|
| `scripts/system_info.sh` | Displays a quick summary of OS, CPU, memory, and disk usage. |
| `scripts/backup.sh` | Creates a timestamped `.tar.gz` backup of a given directory. |
| `scripts/file_organizer.sh` | Sorts files in a directory into sub-folders based on file extension. |

## Usage

Clone the repo and make the scripts executable:

```bash
git clone https://github.com/<your-username>/shell-projects.git
cd shell-projects
chmod +x scripts/*.sh
```

Run any script:

```bash
./scripts/system_info.sh
./scripts/backup.sh ~/Documents ~/Backups
./scripts/file_organizer.sh ~/Downloads
```

## Requirements

- A Unix-like environment (Linux/macOS) or WSL on Windows
- Bash shell

## License

Feel free to use and modify these scripts for your own needs.
