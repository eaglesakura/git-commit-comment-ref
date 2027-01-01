#!/bin/bash

set -euo pipefail

# Default configuration
PREFIX="refs #"
NO_PREFIX=false

usage() {
    echo "Usage: install.sh [--prefix=\"prefix\"] [--no-prefix]"
    echo "       install.sh --help"
    exit 1
}

help() {
    echo "Install the git-flow-hook commit-msg hook into the current git repository."
    echo ""
    echo "Usage: install.sh [--prefix=\"prefix\"] [--no-prefix]"
    echo ""
    echo "Options:"
    echo "  --prefix=\"prefix\"  Prefix appended before the task ID (default: \"refs #\")"
    echo "  --no-prefix        Append only the task ID, without a prefix"
    echo "  -h, --help         Show this help"
    echo ""
    echo "Examples:"
    echo "  install.sh"
    echo "  install.sh --prefix=\"ID:\""
    echo "  install.sh --no-prefix"
    exit 0
}

# Parse arguments
while [[ "$#" -gt 0 ]]; do
    case $1 in
        --prefix=*)
            PREFIX="${1#*=}"
            shift
            ;;
        --no-prefix)
            NO_PREFIX=true
            shift
            ;;
        -h|--help)
            help
            ;;
        *)
            usage
            ;;
    esac
done

# Check if git is available (required to locate the hooks directory)
if ! command -v git > /dev/null 2>&1; then
    echo "Error: git is not installed or not in PATH." >&2
    exit 1
fi

# Check if we are in a git repository
if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo "Error: Not a git repository. Please run this inside a Git repository."
    exit 1
fi

# Resolve the real hooks path via git (respects GIT_DIR, linked worktrees,
# submodules and core.hooksPath) instead of assuming a cwd-relative .git/hooks.
HOOK_PATH="$(git rev-parse --git-path hooks/commit-msg)"
mkdir -p "$(dirname "$HOOK_PATH")"

# Quote PREFIX for safe embedding into the generated hook, so values
# containing quotes, "$" or backticks cannot break (or inject into) it.
PREFIX_Q=$(printf '%q' "$PREFIX")

# Create the hook script content
cat <<EOF > "$HOOK_PATH"
#!/bin/bash

# Configuration set by installer
PREFIX=$PREFIX_Q
NO_PREFIX=$NO_PREFIX

# Get the current branch name
BRANCH=\$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
if [ \$? -ne 0 ]; then
    exit 0
fi

# Split branch by '/' and count tokens
IFS='/' read -ra tokens <<< "\$BRANCH"
token_count=\${#tokens[@]}

# Only proceed if there are 3 or more tokens
if [ "\$token_count" -ge 3 ]; then
    # Extract the task ID: second to last token
    TASK_ID="\${tokens[\$token_count-2]}"

    # Prepare the string to append
    if [ "\$NO_PREFIX" = true ]; then
        APPEND=" \$TASK_ID"
    else
        APPEND=" \$PREFIX\$TASK_ID"
    fi

    COMMIT_MSG_FILE="\$1"
    if [ ! -f "\$COMMIT_MSG_FILE" ]; then
        exit 0
    fi

    # To avoid duplicate appending, check if the task ID is already in the first line
    FIRST_LINE=\$(head -n 1 "\$COMMIT_MSG_FILE")
    if [[ "\$FIRST_LINE" != *"\$TASK_ID"* ]]; then
        # Append to the end of the first line
        sed "1s/$/\$APPEND/" "\$COMMIT_MSG_FILE" > "\$COMMIT_MSG_FILE.tmp" && mv "\$COMMIT_MSG_FILE.tmp" "\$COMMIT_MSG_FILE"
    fi
fi
EOF

# Make the hook executable
chmod +x "$HOOK_PATH"

echo "git-flow-hook has been installed successfully."
echo "Target: $HOOK_PATH"
if [ "$NO_PREFIX" = true ]; then
    echo "Mode: No prefix (just the ID will be appended)"
else
    echo "Mode: Prefix set to '$PREFIX'"
fi
