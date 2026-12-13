{...}: {

  # Wifi and Bluetooth
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;

  networking.hostName = "nixos";

  # Openssh
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
    };
  };   

  # Firewall
  networking.firewall = {
    enable = true;
  # allowedTCPPorts = [ 22 ];
  };   

}
