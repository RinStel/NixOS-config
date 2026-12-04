{ inputs, pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    findutils
    gpu-screen-recorder
    gpu-screen-recorder-gtk
  ];
   imports = [
    inputs.noctalia.homeModules.default
  ];
   # Warning: This is the v4 Home Manager module name from noctalia-shell.
  # v5 uses programs.noctalia plus ~/.config/noctalia/config.toml, while v4
  # uses programs.noctalia-shell plus JSON settings/plugins files.
  programs.noctalia-shell.enable = true;
   # 把“种子配置”放到 XDG 里
  xdg.configFile."noctalia/settings.seed.json".source = ./settings-v4.json;
  xdg.configFile."noctalia/plugins.seed.json".source = ./plugins-v4.json;
   # 激活时：确保运行时配置是普通可写文件，并在重建时从 seed 复制
  home.activation.noctaliaSeedSettings =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      cfg="$HOME/.config/noctalia"
      mkdir -p "$cfg"
       seed_copy() {
        seed="$1"
        target="$2"
         # 如果历史上被 HM 做成 symlink（只读），先还原成普通文件
        if [ -L "$target" ]; then
          rm -f "$target"
        fi
         # 在重建时从 seed 复制
        cp "$seed" "$target"
      }
       seed_copy "$cfg/settings.seed.json" "$cfg/settings.json"
      seed_copy "$cfg/plugins.seed.json" "$cfg/plugins.json"
    '';
}
