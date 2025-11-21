if status is-interactive
    # Commands to run in interactive sessions can go here

## greet message (fastfetch) used in conjunction with fastfetch config directory for copland logo and colors##
 function fish_greeting 
	fastfetch
 end

## personal aliases
alias update="yay -Syu"
alias edit "sudo nano"
alias hyprconfig "sudo nano ~/.config/hypr/hyprland.conf"
alias reboot="sudo reboot now"
alias grep='grep --colour=auto' # color
alias egrep='egrep --colour=auto' # color
alias fgrep='fgrep --colour=auto'

end

function config
    /usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME $argv
end
