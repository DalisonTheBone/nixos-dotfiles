{ pkgs, ... }: {

  users.mutableUsers = true;

  users.defaultUserShell = pkgs.bash; # default shell

  users.users.dalaison = {
    isNormalUser = true;
    home = "/home/dalaison";
    description = "main user";
    extraGroups = [ "wheel" "networkmanager" "libvirtd" ];
    initialPassword = "password";
    shell = pkgs.fish; # main user shell
  };
}