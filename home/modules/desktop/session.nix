{ lib, ... }:

{
  # Noctalia v5 writes generated themes; Home Manager owns only the main configs.
  xdg.configFile."kitty/kitty.conf".source = ../../../dotfiles/.config/kitty/kitty.conf;
  xdg.configFile."kitty/scroll_mark.py".source = ../../../dotfiles/.config/kitty/scroll_mark.py;
  xdg.configFile."kitty/search.py".source = ../../../dotfiles/.config/kitty/search.py;

  xdg.configFile."niri/config.kdl".source = ../../../dotfiles/.config/niri/config.kdl;

  # 确保 Noctalia 要写的文件存在且为“普通文件”（不是 symlink）
  home.activation.fixNoctaliaWritableTargets = lib.hm.dag.entryBefore ["writeBoundary"] ''
    # 1) 先把 ~/.config/kitty 和 ~/.config/niri 从 symlink 还原成真实目录
    if [ -L "$HOME/.config/kitty" ]; then rm -f "$HOME/.config/kitty"; fi
    if [ -L "$HOME/.config/niri" ]; then rm -f "$HOME/.config/niri"; fi
    mkdir -p "$HOME/.config/kitty/themes" "$HOME/.config/niri"

    # 2) 确保 noctalia 输出文件是“普通文件”（不是 symlink）
    if [ -L "$HOME/.config/kitty/themes/noctalia.conf" ]; then rm -f "$HOME/.config/kitty/themes/noctalia.conf"; fi
    if [ -L "$HOME/.config/niri/noctalia.kdl" ]; then rm -f "$HOME/.config/niri/noctalia.kdl"; fi

    test -e "$HOME/.config/kitty/themes/noctalia.conf" || : > "$HOME/.config/kitty/themes/noctalia.conf"
    test -e "$HOME/.config/niri/noctalia.kdl" || : > "$HOME/.config/niri/noctalia.kdl"
  '';
  # ------------------------------------------------


  # 将kitty作为默认终端
  xdg.dataFile."xfce4/helpers/kitty.desktop".text = ''
    [Desktop Entry]
    Version=1.0
    Type=X-XFCE-Helper
    Name=kitty
    StartupNotify=true
    X-XFCE-Binaries=kitty;
    X-XFCE-Category=TerminalEmulator
    X-XFCE-Commands=kitty;
    X-XFCE-CommandsWithParameter=kitty -e "%s";
    Icon=kitty
  '';

  xdg.configFile."xfce4/helpers.rc".text = ''
    TerminalEmulator=kitty
    TerminalEmulatorDismissed=true
  '';

}
