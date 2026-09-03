{
  flake.nixosModules.extra = { pkgs, ... }: {
    
    environment.systemPackages = with pkgs; [
      celluloid
      onlyoffice-desktopeditors
    ];
  
  };
}
