{ pkgs-unstable, ... }:
{
  home.packages = [
    pkgs-unstable.typst
    pkgs-unstable.tinymist
  ];
}
