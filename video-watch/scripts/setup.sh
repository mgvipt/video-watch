#!/usr/bin/env bash
# video-watch setup. Usage:
#   setup.sh --check            show what is installed (changes nothing)
#   setup.sh --install          install missing programs (Homebrew on macOS, apt on Debian/Ubuntu)
#   setup.sh --model turbo      download speech model large-v3-turbo-q5_0 (~550 MB, best quality)
#   setup.sh --model small      download speech model small (~190 MB, faster, weaker on non-English)
set -u
MODEL_DIR="${VIDEO_WATCH_MODEL_DIR:-$HOME/.cache/video-watch}"
HF="https://huggingface.co/ggerganov/whisper.cpp/resolve/main"

have() { command -v "$1" >/dev/null 2>&1; }

check() {
  local ok=1
  for b in ffmpeg ffprobe yt-dlp; do
    if have "$b"; then echo "OK      $b"; else echo "MISSING $b"; ok=0; fi
  done
  if have deno; then echo "OK      deno (YouTube JS challenges)"; else echo "MISSING deno (optional: helps when YouTube blocks downloads)"; fi
  if have whisper-cli || have whisper-cpp; then echo "OK      whisper.cpp"; else echo "MISSING whisper.cpp (speech recognition)"; fi
  local m=""
  for d in "$MODEL_DIR" "$HOME/.cache/whisper" /opt/homebrew/share/whisper-cpp /usr/local/share/whisper-cpp; do
    for f in ggml-large-v3-turbo.bin ggml-large-v3-turbo-q5_0.bin ggml-large-v3.bin ggml-medium.bin ggml-small.bin ggml-base.bin; do
      [ -f "$d/$f" ] && [ -z "$m" ] && m="$d/$f"
    done
  done
  if [ -n "$m" ]; then echo "OK      model $m"; else echo "MISSING speech model (run: setup.sh --model turbo)"; fi
  [ $ok -eq 1 ] && echo "READY: video can be analysed (speech needs whisper.cpp + model)" || echo "NOT READY: run setup.sh --install"
}

install() {
  if [ "$(uname)" = "Darwin" ]; then
    have brew || { echo "Homebrew is required: https://brew.sh"; exit 2; }
    for p in ffmpeg yt-dlp whisper-cpp deno; do brew list "$p" >/dev/null 2>&1 || brew install "$p"; done
  elif have apt-get; then
    echo "Needs sudo: sudo apt-get install -y ffmpeg python3-pip && pip install -U --user yt-dlp faster-whisper"
    exit 2
  else
    echo "Install ffmpeg and yt-dlp with your package manager, then: pip install -U yt-dlp faster-whisper"
    exit 2
  fi
}

model() {
  local name
  case "${1:-turbo}" in
    turbo) name="ggml-large-v3-turbo-q5_0.bin" ;;
    small) name="ggml-small.bin" ;;
    *) echo "unknown model: $1 (turbo|small)"; exit 2 ;;
  esac
  mkdir -p "$MODEL_DIR"
  if [ -f "$MODEL_DIR/$name" ]; then echo "already here: $MODEL_DIR/$name"; return; fi
  echo "downloading $name to $MODEL_DIR ..."
  curl -L --fail --progress-bar -o "$MODEL_DIR/$name.part" "$HF/$name" && mv "$MODEL_DIR/$name.part" "$MODEL_DIR/$name" && echo "done: $MODEL_DIR/$name"
}

case "${1:---check}" in
  --check) check ;;
  --install) install; check ;;
  --model) model "${2:-turbo}" ;;
  *) sed -n 2,6p "$0" ;;
esac
