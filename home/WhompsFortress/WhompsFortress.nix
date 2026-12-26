{ pkgs, inputs, ... }: 

{
  imports = [
    inputs.niri-nix.homeModules.default
    inputs.noctalia.homeModules.default
    ../../modules/home/common
    ../../modules/home/WhompsFortress
  ];
  
  home.stateVersion = "26.11";
}
