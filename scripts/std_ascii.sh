
#!/usr/bin/env bash

# ============================================================
# Configuration
# ============================================================

ASCII_ART_DIR="$HOME/scripts/ascii_arts"
ENABLE_RANDOM_ASCII_ART="true"
DEFAULT_ASCII_ART_FILE="default.txt"

# ============================================================
# Lock: one terminal at a time
# ============================================================

LOCK_FILE="/tmp/ascii_art_${UID:-$(id -u)}.lock"

exec 9>"$LOCK_FILE"

if ! flock -n 9; then
    exec 9>&-
    return 0
fi

# Keep FD 9 open in the current shell.
# The lock is released when that shell exits.

# ============================================================
# Select ASCII art
# ============================================================

art_files=()
selected=""

if [[ "$ENABLE_RANDOM_ASCII_ART" == "true" ]] &&
   [[ -d "$ASCII_ART_DIR" ]]; then

    while IFS= read -r file; do
        art_files+=("$file")
    done < <(find "$ASCII_ART_DIR" -maxdepth 1 -type f)

    if (( ${#art_files[@]} > 0 )); then
        if [[ -n "${ZSH_VERSION:-}" ]]; then
            index=$(( RANDOM % ${#art_files[@]} + 1 ))
        else
            index=$(( RANDOM % ${#art_files[@]} ))
        fi

        selected="${art_files[$index]}"
    fi
fi

if [[ -z "$selected" ]]; then
    selected="$ASCII_ART_DIR/$DEFAULT_ASCII_ART_FILE"
fi

# ============================================================
# Display
# ============================================================

if [[ -f "$selected" ]]; then
    cat "$selected"
else
    printf 'ASCII art file not found: %s\n' "$selected"
fi

printf '\n[%s | %s]\n\n' \
    "$(date +'%d/%m/%y')" \
    "$(LC_TIME=en_US.UTF-8 date +'%I:%M %p')"
