# Disable the default Fish greeting
set -g fish_greeting

# Initialize Starship prompt
if status is-interactive
    starship init fish | source
end