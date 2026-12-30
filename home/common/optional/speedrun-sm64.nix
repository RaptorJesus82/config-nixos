{ pkgs, ... }:

{
  home.packages = with pkgs; [
    rmg-wayland
    libresplit
  ];
}
