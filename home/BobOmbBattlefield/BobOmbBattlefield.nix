{ pkgs, inputs, ... }:

{
  imports = [
    inputs.niri-nix.homeModules.default
    inputs.noctalia.homeModules.default
    ../../modules/home/common
    #../../modules/home/BobOmbBattlefield/fichier1.nix 
  ];
  
  home.stateVersion = "26.11";
} 
