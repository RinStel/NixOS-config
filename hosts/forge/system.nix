{ pkgs, ... }:

{


  nixpkgs.overlays = [
    # 在此添加overlay
  ];


  # Bootloader.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.supportedFilesystems = [ "ntfs" ];


  security.polkit.enable = true;

  # 开启flake
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # 镜像源配置
  nix.settings = {
    substituters = [
      "https://mirrors.ustc.edu.cn/nix-channels/store"
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://cache.nixos.org/"
    ];
    # 增加下载缓冲区大小
    download-buffer-size = 524288000;
  };

  # Set your time zone.
  time.timeZone = "Asia/Shanghai";

  # Enable the X11 windowing system.
  services.xserver.enable = true;


  services.displayManager.defaultSession = "niri";

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };


  # 为gnome视频软件使用openGl
  environment.sessionVariables.GDK_GL = "gles";

  # Enable CUPS to print documents.
  #services.printing.enable = true;
  #services.printing.drivers = [ pkgs.hplip ];

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.zikun = {
    isNormalUser = true;
    description = "zikun";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager" "wheel" "video" "input"
      "dialout"   # /dev/ttyUSB*, /dev/ttyACM*
      "plugdev"   # 一些调试器用
    ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  nixpkgs.config = {
    allowUnfree = true;  # Allow unfree packages
  };

  programs.zsh.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  environment.sessionVariables.ELECTRON_OZONE_PLATFORM_HINT = "wayland";

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [

    brightnessctl

   gnome-extension-manager
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
  ];

  # 自动垃圾清理
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  nix.optimise.automatic = true;


  # ----------以下是一些系统级的修补------------

  # Attention this
  environment.pathsToLink = [
    "/share/fastfetch"
    "/share/wayland-sessions"
  ];

  # 尽量修复字体模糊
  fonts.fontconfig = {
    enable = true;
    antialias = true;
  
    hinting = {
      enable = true;
      style = "slight";
      autohint = true;
    };
  
    subpixel = {
      rgba = "none";       # 如果出现彩边/更虚，尝试 "rgb" 或 "bgr"
      lcdfilter = "default";
    };
  };

  # 解决切换到Windows系统后时间异常的问题
  time.hardwareClockInLocalTime = false; # 暂时禁用

  # 修复：字体解析异常
  environment.sessionVariables = {
    FONTCONFIG_FILE = "/etc/fonts/fonts.conf";
    FONTCONFIG_PATH = "/etc/fonts";
  };


  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # This value determines the NixOS release from which the default
  system.stateVersion = "26.05"; # Did you read the comment?

}
