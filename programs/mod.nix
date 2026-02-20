{ config, pkgs, ... }:

{
  imports = [
    ./browser.nix
    ./development.nix
    ./file_explorer.nix
  ];
}
