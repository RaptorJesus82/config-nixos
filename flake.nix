{
  description = "My NixOS system";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-nix = {
      url = "git+https://codeberg.org/BANanaD3V/niri-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    secrets = {
      url = "git+ssh://git@github.com/RaptorJesus82/secret-nixos";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.BobOmbBattlefield = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/BobOmbBattlefield.nix
	./home/BobOmbBattlefield.nix
        inputs.home-manager.nixosModules.home-manager
	inputs.niri-nix.nixosModules.default
	inputs.noctalia-greeter.nixosModules.default
	inputs.sops-nix.nixosModules.sops
      ];
    };
    nixosConfigurations.WhompsFortress = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/WhompsFortress.nix
	./home/WhompsFortress.nix
        inputs.home-manager.nixosModules.home-manager
	inputs.niri-nix.nixosModules.default
	inputs.noctalia-greeter.nixosModules.default
	inputs.sops-nix.nixosModules.sops
      ];
    };
  };
}
