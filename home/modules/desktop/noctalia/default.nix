{ inputs, pkgs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    # Niri starts the shell directly; avoid a duplicate user service.
    systemd.enable = false;
    extraPackages = with pkgs; [
      findutils
      gpu-screen-recorder
      slurp
      mpvpaper
    ];
    settings = builtins.readFile ./config.toml + ''

      [[plugins.source]]
      name = "official"
      kind = "path"
      location = "${inputs.noctalia-plugins}"
      enabled = true
    '';
  };

  home.packages = [ pkgs.gpu-screen-recorder-gtk ];
}
