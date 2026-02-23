set -g theme_powerline_fonts no 
set -g theme_nerd_fonts yes
set -U fish_greeting ""

function fish_mode_prompt
end
set -U __done_min_cmd_duration 10000
set -U __done_notification_urgency_level low


set -p PATH ~/.config/nvim/
set -p PATH /usr/share/lua/5.4
set -p PATH ~/.config/nvim/after/plugins/
set -p PATH ~/.local/bin/
set -p PATH ~/bin/
set -p PATH ~/node-v22.11.0-linux-x64/
set -ga fish_user_paths /home/prateektejasvi/.nimble/bin
zoxide init fish | source

if test -f ~/.fish_profile
  source ~/.fish_profile
end

if test -d ~/.local/bin
    if not contains -- ~/.local/bin $PATH
        set -p PATH ~/.local/bin
    end
end


function __history_previous_command
  switch (commandline -t)
  case "!"
    commandline -t $history[1]; commandline -f repaint
  case "*"
    commandline -i !
  end
end

function __history_previous_command_arguments
  switch (commandline -t)
  case "!"
    commandline -t ""
    commandline -f history-token-search-backward
  case "*"
    commandline -i '$'
  end
end


alias gs="git status"
alias nvim="~/.config/nvim/./nvim.appimage"
alias ..='cd ..'
alias cd='z'
alias python='python3'
# Replace ls with eza
alias ls='eza -al --color=always --group-directories-first --icons' # preferred listing
alias la='eza -a --color=always --group-directories-first --icons'  # all files and dirs
alias ll='eza -l --color=always --group-directories-first --icons'  # long format
alias esp='source ~/esp-idf/export.fish'


