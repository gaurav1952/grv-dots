#!/usr/bin/env bash
#state: Shown

CONF_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/tmux-rofi"
PATHS_FILE="$CONF_DIR/paths"
read -ra TERM_CMD <<< "${TERMINAL:-kitty}"

mkdir -p "$CONF_DIR"
touch "$PATHS_FILE"

rofi_menu() { rofi -dmenu -i -p "$1" "${@:2}"; }

# Turn a path into a safe tmux session name (no dots or colons)
session_name() {
  basename "$1" | tr '.:' '__'
}

open_term() {
  exec "${TERM_CMD[@]}" -e "$@"
}

# Build menu
build_menu() {
  # Running sessions
  tmux list-sessions -F "[session] #{session_name}  (#{session_windows} win#{?session_attached, – attached,})" 2>/dev/null

  # Saved paths
  while IFS= read -r p; do
    [ -n "$p" ] && echo "[path] $p"
  done < "$PATHS_FILE"

  echo "[+] Add path"
  echo "[-] Remove path"
}

choice=$(build_menu | rofi_menu "tmux") || exit 0
[ -z "$choice" ] && exit 0

case "$choice" in
  "[session] "*)
    name="${choice#\[session\] }"
    name="${name%%  (*}"
    open_term tmux attach-session -t "$name"
    ;;

  "[path] "*)
    path="${choice#\[path\] }"
    path="${path/#\~/$HOME}"
    if [ ! -d "$path" ]; then
      notify-send "tmux-rofi" "Directory not found: $path"
      exit 1
    fi
    open_term tmux new-session -A -s "$(session_name "$path")" -c "$path"
    ;;

  "[+] Add path")
    new=$(rofi_menu "Add path (e.g. ~/projects/foo)" < /dev/null) || exit 0
    [ -z "$new" ] && exit 0
    expanded="${new/#\~/$HOME}"
    if [ ! -d "$expanded" ]; then
      notify-send "tmux-rofi" "Not a directory: $new"
      exit 1
    fi
    stored="${expanded/#$HOME/\~}"
    grep -qxF "$stored" "$PATHS_FILE" || echo "$stored" >> "$PATHS_FILE"
    exec "$0"
    ;;

  "[-] Remove path")
    rm_choice=$(rofi_menu "Remove path" < "$PATHS_FILE") || exit 0
    [ -z "$rm_choice" ] && exit 0

    tmp_file=$(mktemp "$CONF_DIR/paths.XXXXXX")

    grep -vxF -- "$rm_choice" "$PATHS_FILE" > "$tmp_file" || true

    mv "$tmp_file" "$PATHS_FILE"

    notify-send "tmux-rofi" "Removed: $rm_choice"
    exec "$0"
    ;;
esac
