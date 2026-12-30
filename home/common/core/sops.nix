{ inputs, config, ... }:
{
  imports = [ inputs.sops-nix.homeManagerModules.sops ];

  sops = {
    defaultSopsFile = "${inputs.secrets}/secrets.yaml";
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";

    secrets.github_username = { };
    secrets.mail_perso = { };

    templates."git-identity".content = ''
      [user]
        name = ${config.sops.placeholder.github_username}
        email = ${config.sops.placeholder.mail_perso}
    '';
  };
}
