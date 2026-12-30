{ inputs, config, ... }:
{
  sops = {
    defaultSopsFile = "${inputs.secrets}/secrets.yaml";
    age.keyFile = "/home/raptorjesus/.config/sops/age/keys.txt";
    
    secrets.factorio_username.sopsFile = "${inputs.secrets}/secrets.yaml";
    secrets.factorio_token.sopsFile = "${inputs.secrets}/secrets.yaml";

    templates."factorio.env".content = ''
      NIX_FACTORIO_USERNAME=${config.sops.placeholder.factorio_username}
      NIX_FACTORIO_TOKEN=${config.sops.placeholder.factorio_token}
    '';
  };

  systemd.services.nix-daemon.serviceConfig.EnvironmentFile = config.sops.templates."factorio.env".path;
  systemd.services."nix-daemon@".serviceConfig.EnvironmentFile = config.sops.templates."factorio.env".path;

}
