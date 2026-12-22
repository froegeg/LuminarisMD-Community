#!/bin/sh
# LuminarisMD Community — installer
#
#   curl -LsSf https://raw.githubusercontent.com/froegeg/LuminarisMD-Community/main/install.sh | sh
#
# Termux, Linux (apt, dnf, yum, pacman, apk, zypper), WSL, macOS (Homebrew),
# FreeBSD, Windows (Git Bash).
#
# Opsi (env):
#   LUMINARIS_DIR=~/LuminarisMD   folder tujuan
#   LUMINARIS_LOG=~/luminaris.install.log
#   LUMINARIS_YES=1               pasang paket sistem tanpa bertanya
#   LUMINARIS_SKIP_DEPS=1         lewati paket sistem
#   LUMINARIS_SKIP_INSTALL=1      lewati npm install
#   LUMINARIS_VERBOSE=1           tampilkan semua output perintah
#   LUMINARIS_ZIP_URL=...         sumber ZIP lain
#   NO_COLOR=1                    tanpa warna

set -eu

REPO="froegeg/LuminarisMD-Community"
ZIP_URL="${LUMINARIS_ZIP_URL:-https://github.com/$REPO/releases/latest/download/LuminarisMD.zip}"
DEST="${LUMINARIS_DIR:-$HOME/LuminarisMD}"
LOG="${LUMINARIS_LOG:-$HOME/luminaris.install.log}"
MARK=".install-incomplete"
TMP="" PID="" STEP=0 TOTAL=5

# ── Deteksi platform ────────────────────────────────────────────────
need() { command -v "$1" >/dev/null 2>&1; }

OS=linux PM="" NAME="Linux"
if [ -n "${TERMUX_VERSION:-}" ] || case "${PREFIX:-}" in *com.termux*) true ;; *) false ;; esac; then
  OS=termux PM=pkg NAME="Termux (Android)"
else
  case "$(uname -s)" in
    Darwin) OS=mac NAME="macOS"; need brew && PM=brew ;;
    FreeBSD) OS=bsd NAME="FreeBSD" PM=pkg ;;
    MINGW*|MSYS*|CYGWIN*) OS=windows NAME="Windows (Git Bash)" ;;
    *)
      [ -r /etc/os-release ] && NAME=$(. /etc/os-release && printf '%s' "${PRETTY_NAME:-Linux}")
      grep -qi microsoft /proc/version 2>/dev/null && NAME="$NAME (WSL)"
      for p in apt-get dnf yum pacman apk zypper; do
        if need "$p"; then PM=$p; break; fi
      done ;;
  esac
fi

# ── Tampilan: menyesuaikan lebar layar ──────────────────────────────
width() {
  w="${COLUMNS:-}"
  [ -n "$w" ] || w=$( (stty size </dev/tty) 2>/dev/null | awk '{print $2}')
  case "$w" in ''|*[!0-9]*|0) w=80 ;; esac
  [ "$w" -gt 56 ] && w=56
  [ "$w" -lt 24 ] && w=24
  printf '%s' "$w"
}
W=$(width)

TTY=0; [ -t 1 ] && [ "${TERM:-}" != "dumb" ] && TTY=1
R="" B="" D="" G="" Y="" C="" E=""
if [ "$TTY" = 1 ] && [ -z "${NO_COLOR:-}" ]; then
  E=$(printf '\033')
  R="$E[0m" B="$E[1m" D="$E[2m" G="$E[32m" Y="$E[33m" C="$E[36m" E="$E[31m"
fi
UTF=0
case "${LC_ALL:-${LC_CTYPE:-${LANG:-}}}" in *[Uu][Tt][Ff]*) UTF=1 ;; esac
[ "$OS" = termux ] && UTF=1
if [ "$UTF" = 1 ]; then S_OK="✓" S_NO="✗" S_WARN="!" HR="─" ON="■" OFF="□"
else S_OK="OK" S_NO="X" S_WARN="!" HR="-" ON="#" OFF="."; fi

log()  { printf '%s\n' "$*" >>"$LOG"; }
out()  { printf '%s\n' "$*"; }
rule() { i=0; l=""; while [ $i -lt "$W" ]; do l="$l$HR"; i=$((i+1)); done; out "$D$l$R"; }
ok()   { out " $G$S_OK$R $*"; log "OK  $*"; }
info() { out "   $D$*$R"; log "    $*"; }
warn() { out " $Y$S_WARN$R $*"; log "!!  $*"; }
cmd()  { out "   $C$*$R"; log "    \$ $*"; }   # satu baris utuh agar mudah disalin
fail() {
  out ""; out " $E$S_NO $*$R"; log "XX  $*"
  out "   Log: $LOG"
  exit 1
}
step() {
  STEP=$((STEP+1)); bar=""; i=1
  while [ $i -le $TOTAL ]; do
    if [ $i -le $STEP ]; then bar="$bar$ON"; else bar="$bar$OFF"; fi; i=$((i+1))
  done
  out ""; out "$C$bar$R $B$STEP/$TOTAL $*$R"; log ""; log "== $STEP/$TOTAL $* =="
}

# run "label pendek" perintah...  (output ke log, layar hanya status)
run() {
  label=$1; shift
  log "\$ $*"
  from=$(( $(wc -l <"$LOG") + 1 ))
  if [ "${LUMINARIS_VERBOSE:-0}" = 1 ]; then
    out "   $label..."
    st="$TMP/status"; rm -f "$st"
    { set +e; "$@" 2>&1 </dev/null; echo $? >"$st"; } | tee -a "$LOG"
    rc=$(cat "$st" 2>/dev/null || echo 1)
  else
    "$@" >>"$LOG" 2>&1 </dev/null &
    PID=$!
    if [ "$TTY" = 1 ]; then
      t0=$(date +%s); n=0
      while kill -0 "$PID" 2>/dev/null; do
        case $((n % 4)) in 0) f='|' ;; 1) f='/' ;; 2) f='-' ;; *) f='\' ;; esac
        printf '\r %s %s %s ' "$f" "$label" "$(( $(date +%s) - t0 ))s"
        n=$((n+1)); sleep 0.2 2>/dev/null || sleep 1
      done
      printf '\r%*s\r' "$((W-1))" ""
    else
      out "   $label..."
    fi
    rc=0; wait "$PID" || rc=$?
    PID=""
  fi
  if [ "$rc" -ne 0 ]; then
    last=$(tail -n "+$from" "$LOG" | tail -n 8 | cut -c "1-$((W-3))" | sed 's/^/   /')
    warn "$label gagal:"
    out "$last"
    fail "Perbaiki lalu jalankan ulang."
  fi
  ok "$label"
}

cleanup() {
  [ -z "$PID" ] || kill "$PID" 2>/dev/null || true
  [ -z "$TMP" ] || rm -rf "$TMP"
}
trap cleanup EXIT
trap 'printf "\n"; exit 130' INT
trap 'exit 143' TERM HUP

# ── Paket sistem ────────────────────────────────────────────────────
node_ok() {
  need node && need npm &&
    node -e 'const [a,b]=process.versions.node.split(".").map(Number);process.exit(a>22||(a===22&&b>=13)?0:1)' 2>/dev/null
}

SUDO=""
root_prefix() {
  case "$OS" in termux|mac) return 0 ;; esac
  [ "$(id -u)" -eq 0 ] && return 0
  if need sudo; then SUDO=sudo; elif need doas; then SUDO=doas
  else fail "Butuh root/sudo untuk memasang paket."; fi
}

# pasang paket...  (nama sesuai package manager)
pm_install() {
  case "$PM" in
    apt-get) run "Update daftar paket" $SUDO apt-get update
             run "Pasang paket" $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y "$@" ;;
    dnf|yum) run "Pasang paket" $SUDO "$PM" install -y "$@" ;;
    pacman)  run "Pasang paket" $SUDO pacman -S --needed --noconfirm "$@" ;;
    apk)     run "Pasang paket" $SUDO apk add "$@" ;;
    zypper)  run "Pasang paket" $SUDO zypper --non-interactive install "$@" ;;
    brew)    run "Pasang paket" brew install "$@" ;;
    pkg)     run "Pasang paket" $SUDO env ASSUME_ALWAYS_YES=yes pkg install -y "$@" ;;
  esac
}

confirm() {
  [ "${LUMINARIS_YES:-0}" = 1 ] && return 0
  ( : </dev/tty ) 2>/dev/null || return 1
  printf ' %s [y/N] ' "$1" >/dev/tty
  ans=""; read -r ans </dev/tty || return 1
  case "$ans" in [yY]*) return 0 ;; *) return 1 ;; esac
}

manual_help() {
  case "$OS" in
    windows) cmd "winget install OpenJS.NodeJS.LTS"; cmd "winget install Git.Git"
             info "Lalu buka ulang Git Bash." ;;
    mac)     info "Pasang Homebrew (brew.sh), lalu:"; cmd "brew install node git" ;;
    *)       info "Node >= 22.13: nodejs.org/en/download"
             info "Juga perlu: git curl unzip" ;;
  esac
}

system_deps() {
  if [ "${LUMINARIS_SKIP_DEPS:-0}" = 1 ]; then info "Paket sistem dilewati."; return 0; fi

  if [ "$OS" = termux ]; then
    run "Update paket Termux" env DEBIAN_FRONTEND=noninteractive pkg update -y
    set -- git curl unzip python libvips
    node_ok || set -- "$@" nodejs-lts
    run "Pasang paket" env DEBIAN_FRONTEND=noninteractive pkg install -y "$@"
    return 0
  fi

  set --
  for c in git curl unzip; do need "$c" || set -- "$@" "$c"; done
  if ! node_ok; then
    case "$PM" in
      brew)   set -- "$@" node ;;
      zypper) set -- "$@" nodejs-default npm-default ;;
      pkg) set -- "$@" node npm ;;
      *)      set -- "$@" nodejs npm ;;
    esac
  fi
  if [ $# -eq 0 ]; then ok "Semua sudah ada"; return 0; fi
  warn "Belum ada/terlalu lama: $*"
  if [ -z "$PM" ]; then manual_help; fail "Pasang dulu, lalu jalankan ulang."; fi
  if ! confirm "Pasang dengan $PM?"; then
    manual_help; fail "Dibatalkan. Atau pakai LUMINARIS_YES=1."
  fi
  root_prefix
  if [ -n "$SUDO" ] && [ "$SUDO" = sudo ]; then
    # minta password sekarang, sebelum spinner berjalan
    ( : </dev/tty ) 2>/dev/null && { sudo -v </dev/tty || fail "sudo ditolak."; }
  fi
  pm_install "$@"
}

# canvas tidak punya binary siap pakai di Android, jadi dikompilasi.
termux_canvas() {
  [ "$OS" = termux ] && [ "${LUMINARIS_SKIP_DEPS:-0}" != 1 ] || return 0
  grep -q '"canvas"' package.json || return 0
  run "Pasang alat build canvas" env DEBIAN_FRONTEND=noninteractive pkg install -y \
    build-essential binutils pkg-config xorgproto libcairo pango libjpeg-turbo giflib librsvg
  export GYP_DEFINES="android_ndk_path=''"
}

# ── Mulai ───────────────────────────────────────────────────────────
: >"$LOG" 2>/dev/null || { printf 'Tidak bisa menulis log: %s\n' "$LOG" >&2; exit 1; }
TMP=$(mktemp -d)

out ""; rule
out " ${B}LuminarisMD$R installer"
out " $D$NAME · $(uname -m)$R"
rule
log "LuminarisMD installer $(date -u '+%Y-%m-%d %H:%M:%S UTC') | $NAME | $(uname -m) | pm=${PM:-none}"
[ "$OS" = termux ] && info "Jangan tutup Termux. Bisa 5-15 menit."

RESUME=0
if [ -f "$DEST/$MARK" ]; then RESUME=1
elif [ -e "$DEST" ] && [ -n "$(ls -A "$DEST" 2>/dev/null)" ]; then
  fail "Folder $DEST tidak kosong. Set LUMINARIS_DIR=/path/lain"
fi

step "Paket sistem"
system_deps

step "Cek Node.js"
node_ok || { manual_help; fail "Butuh Node.js >= 22.13.0 dan npm (sekarang: $(node -v 2>/dev/null || echo tidak ada))."; }
ok "Node.js $(node -v)"
for c in curl unzip git; do need "$c" || fail "'$c' belum terpasang."; done

step "Unduh"
if [ "$RESUME" = 1 ]; then
  ok "Melanjutkan instalasi sebelumnya"
else
  run "Unduh rilis terbaru" curl -fsSL --retry 3 "$ZIP_URL" -o "$TMP/pkg.zip"
fi

step "Ekstrak"
if [ "$RESUME" = 1 ]; then
  ok "Sudah diekstrak"
else
  run "Ekstrak paket" unzip -q "$TMP/pkg.zip" -d "$TMP/src"
  SRC="$TMP/src"
  set -- "$SRC"/*
  if [ $# -eq 1 ] && [ -d "$1" ]; then SRC=$1; fi
  [ -f "$SRC/package.json" ] || fail "ZIP tidak valid (package.json tidak ada)."
  mkdir -p "$DEST"
  : >"$DEST/$MARK"
  cp -R "$SRC"/. "$DEST"/
fi
cd "$DEST"

step "Dependensi npm"
if [ "${LUMINARIS_SKIP_INSTALL:-0}" = 1 ]; then
  info "npm install dilewati."
else
  termux_canvas
  run "npm install (agak lama)" npm install --no-audit --no-fund
  [ "$OS" != termux ] || run "Pasang sharp (wasm)" npm install --no-audit --no-fund @img/sharp-wasm32
fi
rm -f "$MARK"

# ── Selesai ─────────────────────────────────────────────────────────
out ""; rule
out " $G$B$S_OK Instalasi selesai$R"
rule
out " ${B}1.$R Masuk folder"; cmd "cd \"$DEST\""
out " ${B}2.$R Isi botNumber, ownerNumber, botName"; cmd "nano config.js"
out " ${B}3.$R Jalankan"; cmd "npm start"
out " ${B}4.$R Tautkan WhatsApp (pairing/QR)"

if ! need ffmpeg; then
  out ""; warn "ffmpeg belum ada (audio/video):"
  case "$PM" in
    pkg)     if [ "$OS" = termux ]; then cmd "pkg install ffmpeg"; else cmd "sudo pkg install ffmpeg"; fi ;;
    apt-get) cmd "sudo apt-get install ffmpeg" ;;
    pacman)  cmd "sudo pacman -S ffmpeg" ;;
    apk)     cmd "apk add ffmpeg" ;;
    brew)    cmd "brew install ffmpeg" ;;
    dnf|yum|zypper) cmd "sudo $PM install ffmpeg"; info "Mungkin perlu repo tambahan." ;;
    *)       if [ "$OS" = windows ]; then cmd "winget install Gyan.FFmpeg"; else info "ffmpeg.org/download.html"; fi ;;
  esac
fi
[ "$OS" != termux ] || { out ""; info "Agar bot tidak dimatikan Android:"; cmd "termux-wake-lock"; }
out ""; info "Log: $LOG"
