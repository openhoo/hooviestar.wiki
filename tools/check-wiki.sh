#!/usr/bin/env bash
set -euo pipefail

wiki_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

while IFS= read -r asset; do
  [[ -f "$wiki_root/$asset" ]] || {
    printf 'Fehlendes Asset: %s\n' "$asset" >&2
    exit 1
  }
done < <(
  rg -No '\]\(assets/[^) ]+' "$wiki_root" --glob '*.md' \
    | sed -E 's#.*\]\((assets/[^)?]+).*#\1#' \
    | sort -u
)

while IFS= read -r page; do
  [[ -f "$wiki_root/$page.md" ]] || {
    printf 'Fehlende Wiki-Seite: %s\n' "$page" >&2
    exit 1
  }
done < <(
  rg -No '\[\[[^]|]+' "$wiki_root" --glob '*.md' \
    | sed -E 's#.*\[\[([^]|]+).*#\1#' \
    | sort -u
)

if rg -n '/home/wakemeup|/tmp/hooviestar-docs' "$wiki_root" --glob '*.md'; then
  printf 'Lokaler Pfad in veröffentlichter Dokumentation gefunden.\n' >&2
  exit 1
fi

for image in "$wiki_root"/assets/screenshots/*.png "$wiki_root"/assets/gifs/*.gif; do
  identify "$image" >/dev/null
done

for video in "$wiki_root"/assets/videos/*.webm; do
  ffprobe -v error -select_streams v:0 \
    -show_entries stream=codec_name,width,height,avg_frame_rate \
    -show_entries format=duration,size \
    -of default=noprint_wrappers=1 "$video" >/dev/null
done

for gif in "$wiki_root"/assets/gifs/*.gif; do
  rg -a -q 'NETSCAPE2\.0' "$gif" || {
    printf 'GIF ohne Loop-Metadaten: %s\n' "$gif" >&2
    exit 1
  }
done

printf 'Wiki geprüft: %s Seiten, %s PNGs, %s GIFs, %s WebMs\n' \
  "$(find "$wiki_root" -maxdepth 1 -name '*.md' | wc -l)" \
  "$(find "$wiki_root/assets/screenshots" -name '*.png' | wc -l)" \
  "$(find "$wiki_root/assets/gifs" -name '*.gif' | wc -l)" \
  "$(find "$wiki_root/assets/videos" -name '*.webm' | wc -l)"
