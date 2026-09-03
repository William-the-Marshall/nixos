{
  flake.nixosModules.networking = { pkgs, ... }: {
  
    environment.systemPackages = with pkgs; [
      wireguard-tools
      proton-vpn
    ];

    networking.firewall.checkReversePath = false;

  };
}
