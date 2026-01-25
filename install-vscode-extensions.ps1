$extensions = @(
    "asvetliakov.vscode-neovim",
    "azemoh.one-monokai"
    "bbenoist.nix",
    "bmpenuelas.markdown-preview-wavedrom",
    "catppuccin.catppuccin-vsc",
    "catppuccin.catppuccin-vsc-icons",
    "eamodio.gitlens",
    "esbenp.prettier-vscode",
    "github.copilot",
    "github.copilot-chat",
    "gruntfuggly.todo-tree",
    "hediet.vscode-drawio",
    "jdinhlife.gruvbox",
    "kirozen.dokuwiki",
    "matangover.mypy",
    "ms-python.debugpy",
    "ms-python.python",
    "ms-python.vscode-pylance",
    "ms-python.vscode-python-envs",
    "ms-toolsai.jupyter",
    "ms-toolsai.jupyter-keymap",
    "ms-toolsai.jupyter-renderers",
    "ms-toolsai.vscode-jupyter-cell-tags",
    "ms-toolsai.vscode-jupyter-slideshow",
    "ms-vscode-remote.remote-ssh",
    "ms-vscode-remote.remote-ssh-edit",
    "ms-vscode-remote.remote-wsl",
    "ms-vscode.powershell",
    "ms-vscode.remote-explorer",
    "mshr-h.veriloghdl",
    "nopeslide.vscode-drawio-plugin-rtl",
    "nopeslide.vscode-drawio-plugin-wavedrom",
    "tamasfe.even-better-toml",
    "usernamehw.errorlens",
    "zixuanwang.linkerscript"
)

foreach ($ext in $extensions) {
    code --install-extension $ext
}