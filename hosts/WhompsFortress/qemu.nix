{ pkgs, ... }:
{

  boot.extraModprobeConfig = ''
    options kvm_intel nested=1
  '';
    
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
    };
  };

  programs.virt-manager.enable = true;
  users.users.raptorjesus.extraGroups = [ "libvirtd" ];
}

