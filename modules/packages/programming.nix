{
  flake.nixosModules.programming = { pkgs, ... }: {

    environment.systemPackages = with pkgs; [
      gcc
      pcmanfm
      shared-mime-info
      lxmenu-data
      gnumake
      cmake
      go
      cargo rustc
      delve
      python3
      gopls
      lua-language-server
      nil
      nixpkgs-fmt
      lua-language-server
    ];

    services.gvfs.enable = true;
    services.udisks2.enable = true;
    services.devmon.enable = true;
  };
}
