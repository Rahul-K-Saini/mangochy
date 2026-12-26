# Mangochy Fish environment, aliases, and helper functions
set -gx MANGOCHY_PATH "$HOME/.local/share/mangochy"
fish_add_path -g "$MANGOCHY_PATH/bin" "$HOME/.local/bin"

set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx TERMINAL foot
set -g fish_greeting

# File listing (eza with fallback)
if command -q eza
  alias ls 'eza -lh --group-directories-first --icons=auto'
  alias lsa 'ls -a'
  alias lt 'eza --tree --level=2 --long --icons --git'
  alias lta 'lt -a'
else
  alias ls 'command ls -lh --color=auto'
  alias lsa 'command ls -lah --color=auto'
end

# Navigation & tools
alias .. 'cd ..'
alias ... 'cd ../..'
alias .... 'cd ../../..'
alias m 'mangochy'
alias lg 'lazygit'
alias g 'git'
alias gcm 'git commit -m'
alias gcam 'git commit -a -m'
alias gcad 'git commit -a --amend'

function n --description "Open Neovim in current directory or on given paths"
  if test (count $argv) -eq 0
    command nvim .
  else
    command nvim $argv
  end
end

function ff --description "Fuzzy-find files with bat preview"
  if command -q bat
    fzf --preview 'bat --style=numbers --color=always {}' $argv
  else
    fzf $argv
  end
end

function eff --description "Fuzzy-find and edit a file in $EDITOR"
  set -l file (ff)
  if test -n "$file"
    $EDITOR "$file" $argv
  end
end

function zd --description "Smart cd via zoxide"
  if test (count $argv) -eq 0
    builtin cd ~
  else if test -d "$argv[1]"
    builtin cd "$argv[1]"
  else if functions -q __zoxide_z
    __zoxide_z $argv; or return 1
    printf "\U000F17A9 %s\n" (pwd)
  else
    echo "Error: directory not found: $argv[1]" >&2
    return 1
  end
end

function open --description "Open file or URL with default desktop app"
  xdg-open $argv >/dev/null 2>&1 &
  disown
end

function compress --description "Create tar.gz archive from directory or file"
  if test (count $argv) -lt 1
    echo "Usage: compress <path>" >&2
    return 1
  end
  set -l target (string trim -r -c / -- $argv[1])
  tar -czf "$target.tar.gz" "$target"
end

alias decompress 'tar -xzf'

function iso2sd --description "Write an ISO image to a block device"
  if test (count $argv) -lt 2
    echo "Usage: iso2sd <input.iso> <device>" >&2
    return 1
  end
  set -l iso $argv[1]
  set -l drive $argv[2]
  if not test -f "$iso" -a -r "$iso"
    echo "Error: cannot read ISO file: $iso" >&2
    return 1
  end
  if not test -b "$drive"
    echo "Error: not a block device: $drive" >&2
    return 1
  end
  read -P "Erase $drive and write $iso? [y/N] " -l confirm
  if string match -qi y -- "$confirm"
    sudo dd bs=4M status=progress oflag=sync if="$iso" of="$drive"
    and sudo eject "$drive"
  end
end

function format-drive --description "Format an entire drive as a single exFAT partition"
  if test (count $argv) -ne 2
    echo "Usage: format-drive <device> <label>" >&2
    echo "Available drives:"
    lsblk -d -o NAME,SIZE,MODEL -n
    return 1
  end
  set -l drive $argv[1]
  set -l label $argv[2]
  if not test -b "$drive"
    echo "Error: not a block device: $drive" >&2
    return 1
  end
  echo "WARNING: This will completely erase $drive and label it '$label'."
  read -P "Continue? [y/N] " -l confirm
  if string match -qi y -- "$confirm"
    sudo wipefs -a "$drive"; or return 1
    sudo parted -s "$drive" mklabel gpt mkpart primary 1MiB 100% set 1 msftdata on; or return 1
    set -l part "$drive"1
    if string match -qr '[0-9]$' -- "$drive"
      set part "$drive"p1
    end
    sudo partprobe "$drive" 2>/dev/null; or true
    sudo udevadm settle 2>/dev/null; or true
    sudo mkfs.exfat -n "$label" "$part"
  end
end

function img2jpg --description "Convert image(s) to JPG"
  for img in $argv
    set -l base (path change-extension "" -- "$img")
    magick "$img" -quality 90 "$base.jpg"
  end
end

function img2png --description "Convert image(s) to PNG"
  for img in $argv
    set -l base (path change-extension "" -- "$img")
    magick "$img" "$base.png"
  end
end

function transcode-video-1080p --description "Transcode video to 1080p H.264 MP4"
  if test (count $argv) -lt 1
    echo "Usage: transcode-video-1080p <input>" >&2
    return 1
  end
  set -l base (path change-extension "" -- "$argv[1]")
  ffmpeg -i "$argv[1]" -vf "scale=-2:1080" -c:v libx264 -crf 22 -preset medium -c:a aac -b:a 128k "$base-1080p.mp4"
end

function transcode-video-4k --description "Transcode video to 4K H.264 MP4"
  if test (count $argv) -lt 1
    echo "Usage: transcode-video-4k <input>" >&2
    return 1
  end
  set -l base (path change-extension "" -- "$argv[1]")
  ffmpeg -i "$argv[1]" -vf "scale=-2:2160" -c:v libx264 -crf 22 -preset medium -c:a aac -b:a 160k "$base-4k.mp4"
end
