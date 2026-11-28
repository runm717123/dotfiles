-- Let LazyVim configure the current Tree-sitter API and textobject mappings.
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = { "nix" },
  },
}
