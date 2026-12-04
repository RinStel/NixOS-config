{ pkgs, ... }:

{
  # 修复：无法连接不遵循规范的的WPA2企业网络
  systemd.services.wpa_supplicant.environment.OPENSSL_CONF = pkgs.writeText "openssl.cnf" ''
    openssl_conf = openssl_init

    [openssl_init]
    ssl_conf = ssl_sect

    [ssl_sect]
    system_default = system_default_sect

    [system_default_sect]
    Options = UnsafeLegacyRenegotiation
    CipherString = Default:@SECLEVEL=0
  '';
}
