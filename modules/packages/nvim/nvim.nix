{inputs, lib, ...}: {
  flake-file.inputs.neovim-nightly-overlay = {
    url = "github:nix-community/neovim-nightly-overlay";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  flake.nixosModules.neovim = {pkgs, ...}: let
    nvim-nightly = inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}.default;
    nvim-deduped = pkgs.symlinkJoin {
      name = "neovim-nightly-deduped";
      paths = [ nvim-nightly ];
      postBuild = ''
        rm -f $out/share/applications/org.neovim.nvim.desktop
      '';
    };
  in {
    environment.systemPackages = [
      nvim-deduped
    ];

    hjem.users.jonf = {
      files = {
        ".config/nvim/init.lua".source = ./config/init.lua;
        ".config/nvim/lua".source = ./config/lua;
        ".config/nvim/after".source = ./config/after;
        ".config/nvim/parser".source = ./config/parser;
        ".config/nvim/plugin".source = ./config/plugin;
        ".config/nvim/queries".source = ./config/queries;
      };

    };
  };
}
