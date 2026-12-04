{ pkgs, ... }:

{
  # ----------- 网络与连接 -------------
  networking.hostName = "forge"; # Define your hostname.
  networking.networkmanager.enable = true;
  networking.wireless.enable = true;
  hardware.bluetooth.enable = true;

  # Configure network proxy if necessary
  networking.enableIPv6 = false;  # 禁用IPv6以避免某些神秘问题
  networking.proxy.default = "http://127.0.0.1:7890/";
  networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  networking.firewall = {
    enable = false;

    trustedInterfaces = [ "eno1" ]; # 没事就别tm瞎开防火墙
    allowedUDPPorts = [ 10003 10020 20011 30011 ];    # 保命: 指定放行端口
  };

  # DNS
  services.resolved = {
    enable = true;
    settings.Resolve.DNSOverTLS = "yes";
  };
  # 这里的 #dns.alidns.com 用于 TLS SNI/证书名匹配
  networking.nameservers = [
    "223.5.5.5#dns.alidns.com"
    "223.6.6.6#dns.alidns.com"
  ];
}
