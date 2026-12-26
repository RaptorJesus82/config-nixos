{ pkgs, config, ... }:

{
  imports = [
    ./niri.nix
    ./noctalia.nix
    ./sops.nix
  ];

  nixpkgs.config.allowUnfree = true;
  
  nixpkgs.overlays = [
    (self: super: {
    # Discord 1.0.171+ needs these in build_info.json to find its
    # staged modules when updates are disabled.
    # https://github.com/NixOS/nixpkgs/issues/587050
      discord = super.discord.override {
        unwrappedDiscord = super.discord.unwrappedDiscord.overrideAttrs (old: {
          nativeBuildInputs = old.nativeBuildInputs ++ [ self.jq ];
          postInstall = (old.postInstall or "") + ''
            for app in $out/opt/*/; do
              jq --arg root "''${app}modules" \
                '. + { disableUpdater: true, localModulesRoot: $root }' \
                  "$app/resources/build_info.json" > build_info.json
                install -m444 build_info.json "$app/resources/build_info.json"
              done
            '';
          });
        };
      })
    ];

  programs.bash.enable = true;
  programs.fuzzel.enable = true;
  programs.firefox.enable = true;
  programs.neovim.enable = true;
  
  programs.git = {
    enable = true;
    includes = [ { path = config.sops.templates."git-identity".path; } ];
    settings = {
      init.defaultBranch = "main";
    };
  };

  programs.nh = {
    enable = true;
    flake = "/home/raptorjesus/dotfiles/flake";
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
  };

  programs.eza = {
    enable = true;
    colors = "auto";
    enableBashIntegration = true;
    git = true;
    icons = "auto";
  };
 
 home.packages = with pkgs; [
    fastfetch
    archipelago
    xwayland-satellite
    wineWow64Packages.stable
    winetricks
    protontricks
    discord
    poptracker
    #factorio
    #factorio-space-age
    pkgs.pkgsRocm.blender
    qbittorrent
    steam-run
    baobab
    jq
    nerd-fonts.jetbrains-mono
    ((pkgs.sm64ap.override {
    _60fps = false;
    bettercamera = false;
    with-discord-rpc = false;
    fix-textures = false;
    no-drawing-distance = false;
    apcpp = pkgs.apcpp.overrideAttrs (old: {
      src = pkgs.fetchFromGitHub {
        owner = "N00byKing";
        repo = "APCpp";
        rev = "6df60798d1ee25e81b9778b6a7f48d52818bddaa";
        hash = "sha256-7foi7h0XH5CCaaCdfgDOrnIheNUXh6g+mWa1MQSVEOg=";
      };
    });
  }).overrideAttrs (old: {
    pname = "sm64ap-spicy";
    env = removeAttrs old.env [ "DISCORDRPC_LD_PATH" ];
    src = pkgs.fetchFromGitHub {
      owner = "Alchav";
      repo = "sm64ex";
      rev = "5a7b69ed7b29315b7070a961e7183b8abcb43500";
      hash = "sha256-aror1nIGupO0v/mOLlV8E/799aPuXx6FNt9mORVTdg4=";
    };
  }))
  ];

}
