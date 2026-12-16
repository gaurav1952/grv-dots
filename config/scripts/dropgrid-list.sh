#!/usr/bin/env bash
#state: hidden
# usage: dropgrid-list LIMIT DIR [DIR...]
# prints "file<TAB>thumbnail" per line, newest first
limit=$1; shift
cache="${XDG_CACHE_HOME:-$HOME/.cache}/dropgrid"
mkdir -p "$cache"

find "$@" -maxdepth 1 -type f -not -name '.*' -printf '%T@\t%p\n' 2>/dev/null \
  | sort -rn | head -n "$limit" | cut -f2- \
  | while IFS= read -r f; do
      thumb=""
      key=$(printf '%s' "$f$(stat -c %Y "$f")" | md5sum | cut -d' ' -f1)
      case "${f,,}" in
        *.png|*.jpg|*.jpeg|*.gif|*.bmp|*.svg)
          thumb="$f" ;;
        *.webp|*.avif|*.heic|*.heif|*.jxl|*.tif|*.tiff|*.ico)
          out="$cache/$key.png"
          if [ ! -f "$out" ]; then
            if command -v magick >/dev/null; then
              magick "${f}[0]" -auto-orient -thumbnail 256x256 "$out" >/dev/null 2>&1
            else
              ffmpeg -v error -y -i "$f" -vf scale=256:-2 -frames:v 1 "$out" >/dev/null 2>&1
            fi
          fi
          [ -f "$out" ] && thumb="$out" ;;
        *.mp4|*.mkv|*.webm|*.mov|*.avi)

      esac
      printf '%s\t%s\n' "$f" "$thumb"
    done
