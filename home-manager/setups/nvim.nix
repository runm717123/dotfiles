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
        # Keep the mutable lockfile out of the immutable configuration tree.
        filter = path: _: builtins.baseNameOf path != "lazy-lock.json";
      };
      recursive = true;
    };
    # Lazy writes this file when installing/updating plugins.
    ".config/nvim/lazy-lock.json".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim/lazy-lock.json";
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
