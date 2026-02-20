{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./git.nix
    ./disk.nix
  ];

  home.packages = with pkgs; [
    btop
    zip
    unzip
    wget
  ];

}
