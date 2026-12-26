#!/bin/bash
set -euo pipefail

REPO_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
MANGOCHY_DIR="$HOME/.local/share/mangochy"
CONFIG_ONLY=false
LINK_REPO=false
ASSUME_YES=false
INITIAL_THEME="tokyo-night"

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Options:
  --config-only     Skip sudo/pacman/systemctl/chsh; symlink repo and install configs only
  --link            Symlink this checkout into ~/.local/share/mangochy instead of copying
  --theme <name>    Initial theme to apply (default: tokyo-night)
  -y, --yes         Non-interactive install (passes --noconfirm to pacman)
  -h, --help        Show this help message
EOF
}

while (( $# > 0 )); do
  case "$1" in
    --config-only)
      CONFIG_ONLY=true
      LINK_REPO=true
      shift
      ;;
    --link)
      LINK_REPO=true
      shift
      ;;
    --theme)
      if (( $# < 2 )); then
        echo "Error: --theme requires a theme name" >&2
        exit 1
      fi
      INITIAL_THEME="$2"
      shift 2
      ;;
    -y|--yes)
      ASSUME_YES=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

say() {
  printf '\033[1;34m==>\033[0m %s\n' "$1"
}

warn() {
  printf '\033[1;33mwarning:\033[0m %s\n' "$1" >&2
}

install_repo() {
  mkdir -p "$(dirname "$MANGOCHY_DIR")"

  local src_real dst_real=""
  src_real=$(realpath "$REPO_DIR")
  if [[ -e $MANGOCHY_DIR ]]; then
    dst_real=$(realpath "$MANGOCHY_DIR")
  fi

  if [[ $src_real == "$dst_real" && $LINK_REPO == false ]]; then
    say "Repository already located at $MANGOCHY_DIR"
    return 0
  fi

  if [[ $LINK_REPO == true ]]; then
    if [[ -d $MANGOCHY_DIR && ! -L $MANGOCHY_DIR ]]; then
      local backup="$MANGOCHY_DIR.bak.$(date +%Y%m%d%H%M%S)"
      warn "Moving existing $MANGOCHY_DIR to $backup"
      mv "$MANGOCHY_DIR" "$backup"
    fi
    ln -sfn "$src_real" "$MANGOCHY_DIR"
    say "Linked $src_real -> $MANGOCHY_DIR"
  else
    if [[ -e $MANGOCHY_DIR || -L $MANGOCHY_DIR ]]; then
      rm -rf "$MANGOCHY_DIR"
    fi
    cp -a "$src_real" "$MANGOCHY_DIR"
    say "Copied repository to $MANGOCHY_DIR"
  fi
}

install_packages() {
  if ! command -v pacman >/dev/null 2>&1; then
    echo "Error: pacman not found. Mangochy targets CachyOS / Arch Linux." >&2
    exit 1
  fi

  if [[ -r /etc/os-release ]] && grep -q '^ID=cachyos' /etc/os-release; then
    say "Detected CachyOS — using optimized CachyOS/Arch repositories"
  else
    warn "Non-CachyOS Arch system detected; continuing with pacman"
  fi

  local -a pkgs=()
  mapfile -t pkgs < <(grep -Ev '^(#|[[:space:]]*$)' "$REPO_DIR/install/packages.txt")

  if (( ${#pkgs[@]} == 0 )); then
    warn "No packages listed in install/packages.txt"
    return 0
  fi

  local -a pacman_args=(-S --needed)
  if [[ $ASSUME_YES == true ]]; then
    pacman_args+=(--noconfirm)
  fi

  say "Installing ${#pkgs[@]} packages via pacman..."
  sudo pacman "${pacman_args[@]}" "${pkgs[@]}"
}

enable_services() {
  local svc
  for svc in NetworkManager.service bluetooth.service power-profiles-daemon.service; do
    if systemctl list-unit-files "$svc" >/dev/null 2>&1; then
      if ! systemctl is-enabled "$svc" >/dev/null 2>&1; then
        say "Enabling $svc"
        sudo systemctl enable "$svc" || warn "Failed to enable $svc"
      fi
    fi
  done
}

setup_directories() {
  if [[ $CONFIG_ONLY == false ]] && command -v xdg-user-dirs-update >/dev/null 2>&1; then
    xdg-user-dirs-update || true
  fi
  mkdir -p \
    "$HOME/Pictures/Screenshots" \
    "$HOME/Pictures/Wallpapers" \
    "$HOME/Videos/Screencasts" \
    "$HOME/.local/bin" \
    "$HOME/.local/state/mangochy/current" \
    "$HOME/.local/state/mangochy/toggles" \
    "$HOME/.cache/mangochy/backgrounds"
}

offer_fish_shell() {
  if [[ ! -x /usr/bin/fish ]]; then
    return 0
  fi
  if [[ ${SHELL:-} == */fish ]]; then
    return 0
  fi
  if [[ ! -t 0 || ! -t 1 ]]; then
    return 0
  fi

  if [[ $ASSUME_YES == true ]]; then
    say "Tip: switch your login shell to Fish with: chsh -s /usr/bin/fish"
    return 0
  fi

  local answer
  read -r -p "Set Fish (/usr/bin/fish) as your default login shell? [y/N] " answer
  if [[ $answer =~ ^[Yy]$ ]]; then
    chsh -s /usr/bin/fish || warn "Could not change login shell"
  fi
}

if [[ $CONFIG_ONLY == false ]]; then
  if (( EUID == 0 )); then
    echo "Error: do not run install.sh as root; run as your regular user." >&2
    exit 1
  fi

  if [[ $ASSUME_YES == false && -t 0 ]]; then
    echo "This will install Mangochy packages (via sudo pacman) and back up existing configs."
    read -r -p "Continue? [Y/n] " reply
    if [[ $reply =~ ^[Nn]$ ]]; then
      echo "Aborted."
      exit 0
    fi
  fi

  install_packages
  enable_services
fi

install_repo
setup_directories

export MANGOCHY_PATH="$MANGOCHY_DIR"
say "Installing configs and command links..."
"$MANGOCHY_DIR/bin/mangochy-refresh" --backup

say "Applying theme: $INITIAL_THEME"
"$MANGOCHY_DIR/bin/mangochy-theme-set" "$INITIAL_THEME"

if [[ $CONFIG_ONLY == false ]]; then
  offer_fish_shell
fi

say "Mangochy installation complete!"
echo "Start a MangoWM session from your display manager (or run 'mango' from a TTY)."
echo "Press Super+Space for the Mangochy menu, Super+K for keybindings."
