{ pkgs, ... }:
{
  imports = [
    ./bluetooth_controller.nix
    ./steam.nix
    ./bootloader.nix
    ./sops.nix
  ];

  nixpkgs.config.allowUnfree = true;
  networking.networkmanager.enable = true;
  security.polkit.enable = true;
  time.timeZone = "Europe/Paris";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  hardware.graphics.enable = true;

  console = {
      font = "Lat2-Terminus16";
      keyMap = "fr";
  #   useXkbConfig = true; # use xkb.options in tty.
  };

  services = {
    xserver = { 
      enable = true;
      xkb = {
        layout = "fr";
        variant = "azerty";
      };
    };
    printing.enable = true;
    tailscale.enable = true;
    pipewire = {
      enable = true;
      pulse.enable = true;
    };
    openssh.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
    displayManager.noctalia-greeter.enable = true;
  };

  programs = {
    htop.enable = true;
    niri.enable = true;
  };

  environment.systemPackages = with pkgs; [
      python3
      unzip
      wget
      kitty
      nemo
      gparted
      sops
      age
  ];

  users.users.raptorjesus = {
      isNormalUser = true;
      extraGroups = [ "wheel" "uinput" "networkmanager" ]; 
  };

  security.wrappers.libresplit = {
    source = "${pkgs.libresplit}/bin/libresplit";
    capabilities = "cap_sys_ptrace+ep";
    owner = "root";
    group = "root";
  };

}
