{ pkgs, ... }:

{
  # 处理 USB 权限问题
  services.udev.extraRules = ''
    # STM32 DFU
    SUBSYSTEM=="usb", ATTR{idVendor}=="0483", MODE="0666"

    # ST-Link
    SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="3748", MODE="0666"

    # SEGGER J-Link
    SUBSYSTEM=="usb", ATTR{idVendor}=="1366", MODE="0666"

    # CH340
    SUBSYSTEM=="usb", ATTR{idVendor}=="1a86", MODE="0666"

    # CP210x
    SUBSYSTEM=="usb", ATTR{idVendor}=="10c4", MODE="0666"

    # 通用串口
    KERNEL=="ttyUSB*", MODE="0666"
    KERNEL=="ttyACM*", MODE="0666"
  '';
}
