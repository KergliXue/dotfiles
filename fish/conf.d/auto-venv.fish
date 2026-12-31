function __auto_venv --on-variable PWD
    # 支持多种虚拟环境目录名
    set -l venv_names .venv venv env .env
    set -l venv_dir ""
    
    # 在当前目录及向上两级目录中查找虚拟环境
    for name in $venv_names
        # 检查当前目录
        if test -f "$PWD/$name/bin/activate.fish"
            set venv_dir "$PWD/$name"
            break
        end
        # 检查父目录（常见于 monorepo）
        if test -f "$PWD/../$name/bin/activate.fish"
            set venv_dir "$PWD/../$name"
            break
        end
    end
    
    if test -n "$venv_dir"
        # 标准化路径
        set venv_dir (realpath $venv_dir)
        
        # 只有当虚拟环境改变时才操作
        if test "$VIRTUAL_ENV" != "$venv_dir"
            # 先退出当前环境（如果有）
            if test -n "$VIRTUAL_ENV"
                deactivate
            end
            # 激活新环境
            source "$venv_dir/bin/activate.fish"
            echo "🐍 已激活: $venv_dir" | string replace -r '.*/([^/]+/[^/]+)$' ' ($1)'
        end
    else
        # 关键：当前目录没有虚拟环境时，自动退出
        if test -n "$VIRTUAL_ENV"
            deactivate
            echo "🚪 已退出虚拟环境"
        end
    end
end
