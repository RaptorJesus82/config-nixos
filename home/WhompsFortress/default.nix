{ inputs, ... }:

{
  home-manager = {
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.raptorjesus = import ./WhompsFortress.nix;
    };
}
