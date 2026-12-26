# Mangochy Fish configuration
# Core environment and helpers live in ~/.config/fish/conf.d/mangochy.fish

if status is-interactive
  if command -q starship
    starship init fish | source
  end

  if command -q zoxide
    zoxide init fish | source
  end

  if command -q fzf
    fzf --fish | source
  end
end
