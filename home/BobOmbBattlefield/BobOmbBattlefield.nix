{ pkgs, inputs, ... }:

{
  imports = [
    inputs.niri-nix.homeModules.default
    inputs.noctalia.homeModules.default
    
    ../common/core

    #../common/optional/fichier1.nix 
  ];
  
  home.stateVersion = "26.11";
} 
