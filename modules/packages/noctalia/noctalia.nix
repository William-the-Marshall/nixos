{inputs, ...}: {

  flake-file.inputs ={
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  flake.nixosModules.noctalia = {pkgs, lib, ...}: {

    environment.systemPackages = with pkgs; [
      evtest
      bemenu
    ];

    imports = [ inputs.noctalia.nixosModules.default ];
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    services.tuned.enable = true;

    hjem.users.jonf = {
      imports = [ inputs.noctalia.hjemModules.default ];
      clobberFiles = true;
      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        settings = lib.importTOML ./config.toml;
      };
    };

  };
}

