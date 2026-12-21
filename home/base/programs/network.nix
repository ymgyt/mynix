{ pkgs, ... }:
{
  home.packages = with pkgs; [
    dig
    ethtool
    inetutils
    lsof
    openssh
    openssl
    tcpdump
    wireshark
  ];
}
