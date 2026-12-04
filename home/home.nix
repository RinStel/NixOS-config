{ pkgs, ... }:

{
  home.username = "zikun";
  home.homeDirectory = "/home/zikun";
  home.stateVersion = "26.05";

  imports = [
    ./modules/desktop/chinese.nix
    ./modules/desktop/noctalia
    ./modules/desktop/session.nix
    ./modules/development/helix.nix
    ./modules/development/vscode.nix
    ./modules/applications/win11-rdp.nix
    ./modules/terminal.nix
  ];

  gtk = {
    enable = true;
    colorScheme = "dark";
    
    gtk4 = {
      enable = true;
      colorScheme = "dark";
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
  
  programs.home-manager.enable = true;
  home.file.".bashrc".source = ../dotfiles/.bashrc;
  home.file.".inputrc".source = ../dotfiles/.inputrc;
  home.file.".vimrc".source = ../dotfiles/.vimrc;

  home.sessionVariables = {
    GO111MODULE = "on";
    GOPROXY = "https://goproxy.cn,direct";
  };

  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  xdg.enable = true;
  #xdg.configFile."btop".source = ../dotfiles/.config/btop;
  xdg.configFile."fastfetch".source = ../dotfiles/.config/fastfetch;

}
