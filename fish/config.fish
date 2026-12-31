if status is-interactive
# Commands to run in interactive sessions can go here

starship init fish | source


# =========带alias的功能======= 
# yazi的控制
function y
    set -l tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    
    set -l cwd (cat "$tmp" 2>/dev/null)
    if test -n "$cwd" -a "$cwd" != "$PWD"
        cd "$cwd"
    end
    
    rm -f "$tmp"
end

# cofig 直接编辑config文件夹
function config
    nvim ~/.config/
end

function lg
  lazygit
end


# 设置全局的环境变量，让 yazi 和其他工具默认使用 nvim
set -gx EDITOR nvim
set -gx VISUAL nvim

end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"
