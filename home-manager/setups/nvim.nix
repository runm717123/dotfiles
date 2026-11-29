{
  config,
  pkgs,
  ...
}: {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    extraPackages = [pkgs.tree-sitter];
  };

  home.file = {
    ".config/nvim" = {
      source = builtins.path {
        path = ../../nvim;
        name = "nvim-config";
        # Lazy and LazyVim both persist state alongside the configuration.
        filter = path: _: !(builtins.elem (builtins.baseNameOf path) ["lazy-lock.json" "lazyvim.json"]);
      };
      recursive = true;
    };
    # Lazy writes this file when installing/updating plugins.
    ".config/nvim/lazy-lock.json".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim/lazy-lock.json";
    # LazyVim saves enabled extras and the last viewed news here.
    ".config/nvim/lazyvim.json".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim/lazyvim.json";
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
