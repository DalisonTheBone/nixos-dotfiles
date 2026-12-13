{ ... }: {

  users.mutableUsers = true;

  users.users.dalaison = {
    isNormalUser = true;
    home = "/home/dalaison";
    description = "main user";
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "password";

  };
}