# git-flow-hook

A lightweight Git hook to automatically append task IDs from branch names to commit messages.

## Features

- **Automatic Task ID Extraction**: Automatically extracts task IDs from branch names following the pattern `feature/id/{taskId}/{anything}`.
- **Smart Commits**: Appends the task ID to the first line of the commit message, preserving subsequent lines.
- **Duplicate Prevention**: Checks if the task ID is already present in the first line to avoid duplicate appending.
- **Highly Configurable**:
  - Custom prefix (e.g., `refs #`, `ID:`, etc.)
  - Option to remove the prefix entirely.
- **Single-liner Installation**: Easy to install with a single command.

## Installation

Run the following command in your Git repository root:

```bash
./install.sh
```

### Options

- `--prefix="YOUR_PREFIX"`: Set a custom prefix (default: `refs #`).
- `--no-prefix`: Install without any prefix.

## Branch Naming Convention

To have the task ID automatically appended, your branch name must follow this pattern:
`{type}/id/{taskId}/{suffix}`

**Examples:**
- `feature/id/123/my-feature` $\rightarrow$ Commit message becomes `[your message] refs #123`
- `fix/id/task-abc/bug-fix` $\rightarrow$ Commit message becomes `[your message] refs #task-abc`

**Non-matching examples (will be ignored):**
- `main` (too few tokens)
- `feature/123` (too few tokens)

## Usage Example

1. Create a branch: `git checkout -b feature/id/456/login-fix`
2. Commit changes: `git commit -am "fix login bug"`
3. Resulting commit message:
   ```text
   fix login bug refs #456
   ```

## License

MIT
