

## Install
```sh
sudo -i
git clone https://github.com/DalisonTheBone/nixos-dotfiles.git
cd nixos-dotfiles
```

```sh
nixos-generate-config --no-filesystems --show-hardware-config > hardware/hardware-configuration.nix
git add -A
nix --experimental-features "nix-command flakes" run 'github:nix-community/disko/latest#disko-install' -- --flake .#nixos --disk main /dev/nvme0n1 --extra-files "$PWD" /etc/nixos --write-efi-boot-entries

```

```sh
reboot
# enter main drive
sudo nixos-rebuild switch --flake /etc/nixos#vm

```