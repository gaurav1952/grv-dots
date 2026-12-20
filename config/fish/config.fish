set -g fish_greeting
# set -g autopair_tab false
if status is-interactive
    #fastfetch
    starship init fish | source
    zoxide init fish   | source

    #------------------------------------
    #File_Path
    #------------------------------------
    # fish_add_path /usr/local/go/bin
    fish_add_path ~/.local/bin

    #------------------------------------
    #Aliases
    #------------------------------------

    alias src='source ~/.config/fish/config.fish'
    alias cls='clear'
    alias cd="z"
    alias v="nvim"
    alias gpp="g++"
    alias ff="fastfetch -c ~/grv-dots/config/fastfetch/post_morden_distro.jsonc"
    alias archfetch="fastfetch"
    alias ns="nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history"
    # alias cpy="wl-copy"
    # alias z="zellij"

    # alias list exa
    alias  l='eza -al --color=always --group-directories-first --icons' # preferred listing
    alias la='eza -a --color=always --group-directories-first --icons'  # all files and dirs
    alias ll='eza -l --color=always --group-directories-first --icons'  # long format
    alias lt='eza -aT --color=always --group-directories-first --icons' # tree listing
    alias l.="eza -a | grep -e '^\.'"                                   # show only dotfiles
    # Back when I was using lagacy distro Arch  ||| pacman alias
    alias u='sudo pacman -Syu'
    alias i='sudo pacman -S'
    alias s='pacman -Ss'
    alias q='pacman -Qs'
    alias d='sudo pacman -R'
    alias rns='sudo pacman -Rns'

    #git 
    alias g='git'
    alias gs='git status'
    alias gst='git status -sb'
    alias ga='git add'
    alias gc='git commit'
    alias gcm='git commit -m'

    alias gl='git log --oneline --graph --decorate'
    alias glg='git log --graph --oneline --all --decorate'
    alias gd='git diff'
    alias gds='git diff --staged'


    #Post Morden Distro alias
    alias nixbuild='sudo nixos-rebuild build --flake ~/grv-dots#grv'
    # alias nixswitch='~/grv-dots/config/scripts/rebuild.sh'
    alias nixswitch='sudo nixos-rebuild switch --flake ~/grv-dots#grv'
    alias hmswitch='home-manager switch --flake ~/grv-dots#grv -b backup'


    #------------------------------------
    #Binds
    #------------------------------------
    bind \b backward-kill-word
    bind \e\[Z 'complete --list'
    
    #------------------------------------
    #Functions
    #------------------------------------
    function mkcd
        mkdir -p $argv[1]; and cd $argv[1]
    end

    function fzf_history
        set -l cmd (history -z | fzf --read0 --height 40% --reverse --scheme=history --query=(commandline) | string collect)
        and commandline -- $cmd
        commandline -f repaint
    end
    bind \cr fzf_history


    function f
        nautilus $argv &; disown
    end   

    function tmux_session
      tmux new -s ( pwd | sed 's/.*\///g' )
    end
    bind \ct tmux_session


    # no exiting or sending EOF 
    bind \cd 'echo; echo "Use exit to quit"; commandline -f repaint'

end
