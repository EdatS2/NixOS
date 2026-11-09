{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.packages = [
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;

    # Enable other frameworks for plugins.
    withNodeJs = true;
    withPython3 = true;
    withRuby = true;

    # Setup aliasing.
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    plugins = with pkgs.vimPlugins; [
      telescope-nvim
      typst-preview-nvim
      gruvbox-baby
      harpoon
      undotree
      vim-tmux-navigator
      luasnip
      nvim-treesitter
      vim-fugitive
      nvim-cmp
      lazy-nvim
      which-key-nvim
      comment-nvim
      vimtex
      nvim-lspconfig
      copilot-vim
      nvim-treesitter-parsers.mermaid
      nvim-treesitter-parsers.cpp
      nvim-treesitter-parsers.cuda
      lualine-nvim
      nvim-web-devicons
      lualine-lsp-progress
      nvim-dap
      nvim-nio
      nvim-dap-ui
      overseer-nvim
      (pkgs.vimUtils.buildVimPlugin {
        name = "devcontainers-nvim";
        nvimSkipModules = [
          "devcontainers.cache"
          "devcontainers.lsp.rpc"
          "devcontainers.lsp.types.meta_model"
          "devcontainers.manager"
          "devcontainers.paths"
        ];
        src = pkgs.fetchFromGitHub {
          owner = "jedrzejboczar";
          repo = "devcontainers.nvim";
          rev = "d8910dbf668b9db7dc21c9ef5c1aea800de804df";
          sha256 = "0qwknjgc0a2i7wbawy4vhfvva4hqcgfl9vjb0454jqr9dwn3sb92";
        };
      })
      netman-nvim
    ];
    extraPackages = with pkgs; [
      nixfmt
      nixd
      cargo
      #    llm-ls
      texliveFull
      llvmPackages_18.clang-tools
      jdk
      python3
      bash-language-server
      # python311Packages.jedi-language-server
      ltex-ls-plus
      lua-language-server
      texlab
      tree-sitter
      ripgrep
      zls
      marksman
      vscode-extensions.vadimcn.vscode-lldb
      vscode-extensions.vadimcn.vscode-lldb.passthru.adapter
      vscode-extensions."ms-vscode".cpptools
      nixfmt
      pyright
      devcontainer
      tinymist
    ];

    # Using normal neovim config to allow reuse on other systems.
  };

  xdg.configFile."nvim".source = ./dotfiles;
}
