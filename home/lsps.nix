{ pkgs, ...}:

{
    home.packages = with pkgs; [
        lua-language-server
        nil
        nixd
        clang-tools
        sqls
        pyright
        gopls
        typescript-language-server
        bash-language-server
        vscode-langservers-extracted

    ];
}
