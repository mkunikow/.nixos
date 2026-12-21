{ username, ... }: {
  disko.devices = {
    disk.main = {
      device = "/dev/nvme0n1";
      type = "disk";
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            priority = 1;
            name = "ESP";
            start = "1M";
            end = "1G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [ "umask=0077" ];
            };
          };
          luks = {
            priority = 2;
            name = "cryptroot";
            end = "-8G";
            content = {
              type = "luks";
              name = "cryptroot";
              settings = { allowDiscards = true; };
              content = {
                type = "btrfs";
                extraArgs = [ "-f" ];
                subvolumes = {
                  "/root" = { mountpoint = "/"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/nix"  = { mountpoint = "/nix"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/home" = { mountpoint = "/home"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/home-snapshots" = { mountpoint = "/home/.snapshots"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/cache" = { mountpoint = "/home/${username}/.cache"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/steam" = { mountpoint = "/home/${username}/.local/share/Steam"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/containers" = { mountpoint = "/home/${username}/.local/share/containers"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/julia" = { mountpoint = "/home/${username}/.julia"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/zed" = { mountpoint = "/home/${username}/.local/share/zed"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                  "/mozilla" = { mountpoint = "/home/${username}/.config/mozilla"; mountOptions = [ "compress=zstd" "noatime" "discard=async" ]; };
                };
              };
            };
          };
          swap = {
            priority = 3;
            name = "swap";
            size = "100%";
            content = {
              type = "swap";
              discardPolicy = "both";
              resumeDevice = true;
            };
          };
        };
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d /home/.snapshots 0750 root users - -"
    "d /home/${username}/.cache 0700 ${username} users - -"
    "d /home/${username}/.config 0700 ${username} users - -"
    "d /home/${username}/.config/mozilla 0700 ${username} users - -"
    "d /home/${username}/.local 0700 ${username} users - -"
    "d /home/${username}/.local/share 0700 ${username} users - -"
    "d /home/${username}/.local/share/Steam 0700 ${username} users - -"
    "d /home/${username}/.local/share/containers 0700 ${username} users - -"
    "d /home/${username}/.local/share/zed 0700 ${username} users - -"
    "d /home/${username}/.julia 0700 ${username} users - -"
  ];
}
