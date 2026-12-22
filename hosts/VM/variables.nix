{
  hostname = "VM-Nix-OS";
  username = "mkunikow";
  userDescription = "Michal Kunikowski";

  disks = {
    system = "/dev/disk/by-id/virto-1";
    home = "/dev/disk/by-id/virto-2";
  };
}
