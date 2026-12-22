{ username, ... }:
let
  variables = import ./variables.nix;
in {
  disko.devices = {
    disk = {
      system = {
        type = "disk";
        device = variables.disks.system;

        content = {
          type = "gpt";

          partitions = {
            ESP = {
              priority = 1;
              size = "1G";
              type = "EF00";

              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };

            luks = {
              size = "100%";

              content = {
                type = "luks";
                name = "cryptroot";

                content = {
                  type = "btrfs";
                  extraArgs = [ "-f" ];

                  subvolumes = {
                    "/@root" = {
                      mountpoint = "/";
                      mountOptions = [ "noatime" "compress=zstd" ];
                    };

                    "/@nix" = {
                      mountpoint = "/nix";
                      mountOptions = [ "noatime" "compress=zstd" ];
                    };

                    "/@log" = {
                      mountpoint = "/var/log";
                      mountOptions = [ "noatime" "compress=zstd" ];
                    };

                    "/@snapshots" = {
                      mountpoint = "/.snapshots";
                      mountOptions = [ "noatime" "compress=zstd" ];
                    };
                  };
                };
              };
            };
          };
        };
      };

      home = {
        type = "disk";
        device = variables.disks.home;

        content = {
          type = "gpt";

          partitions = {
            luks = {
              size = "100%";

              content = {
                type = "luks";
                name = "crypthome";

                content = {
                  type = "btrfs";
                  extraArgs = [ "-f" ];

                  subvolumes = {
                    "/@home" = {
                      mountpoint = "/home";
                      mountOptions = [ "noatime""compress=zstd"];
                    };

                    "/home-snapshots" = {
                      mountpoint = "/home/.snapshots";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };

                    "/cache" = {
                      mountpoint = "/home/${username}/.cache";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };

                    "/steam" = {
                      mountpoint = "/home/${username}/.local/share/Steam";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };

                    "/containers" = {
                      mountpoint = "/home/${username}/.local/share/containers";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };

                    "/julia" = {
                      mountpoint = "/home/${username}/.julia";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };
                    "/zed" = {
                      mountpoint = "/home/${username}/.local/share/zed";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };

                    "/mozilla" = {
                      mountpoint = "/home/${username}/.config/mozilla";
                      mountOptions = [ "compress=zstd" "noatime"];
                    };

                  };
                };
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
