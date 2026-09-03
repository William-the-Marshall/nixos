{inputs, ...}: {

  flake-file.inputs ={
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  flake.nixosModules.spicetify = {pkgs, lib, ...}: let
    spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  in {
    imports = [ inputs.spicetify-nix.nixosModules.default ];
  
    environment.systemPackages = with pkgs; [
      spicetify-cli
    ];
    
    programs.spicetify = {
    enable = true;
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      shuffle
    ];
    
    theme = spicePkgs.themes.defaultDynamic;
    
    };
  };

}
