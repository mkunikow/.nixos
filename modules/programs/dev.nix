{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    zed-editor-fhs # Zed Editor
  ];
}
