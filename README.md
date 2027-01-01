# git-flow-hook

A lightweight Git hook to automatically append task IDs from branch names to commit messages.

## Features

- **Automatic Task ID Extraction**: Automatically extracts task IDs from branch names following the pattern `feature/id/{taskId}/{anything}`.
- **Smart Commits**: Appends the task ID to the first line of the commit message, preserving subsequent lines.
- **Duplicate Prevention**: Checks if the task ID is already present in the first line to avoid duplicate appending.
- **Highly Configurable**:
  - Custom prefix (e.g., `refs #`, `ID:`, etc.)
  - Option to remove the prefix entirely.
- **Remote Installation**: Install with a single command, without cloning this repository.

## Installation

Requires `git` and `curl`. Run the following command inside the repository
you want the hook in (any subdirectory works) — no need to clone this
repository:

```bash
script="$(curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh)" && /bin/bash -c "$script"
```

The `&&` ensures the installer is not run (and a download failure is not
reported as success) if `curl` fails. The `_` in the option examples below
is a placeholder so that the options are passed to the installer as its
arguments.

### Options

- `--prefix="YOUR_PREFIX"`: Set a custom prefix (default: `refs #`).

  ```bash
  script="$(curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh)" && /bin/bash -c "$script" _ --prefix="YOUR_PREFIX"
  ```

- `--no-prefix`: Install without any prefix.

  ```bash
  script="$(curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh)" && /bin/bash -c "$script" _ --no-prefix
  ```

> **Security note:** This downloads and executes code from the URL above, so
> only run it from this repository's official URL. To inspect the script
> before running it, fetch it without executing it:
> `curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh`

### Local installation (alternative)

If you already have a local copy of `install.sh`, run it directly instead:

```bash
./install.sh [--prefix="YOUR_PREFIX"] [--no-prefix]
```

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
