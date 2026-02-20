{ config, pkgs, ... }:

{
  home.packages = with pkgs; [ gh ];

  programs.git = {
    enable = true;
    settings = {
      credential.helper = "store";
      user = {
        name = "OpenClaw"; # Just examples
        email = "openclaw@gmail.com"; # Just examples
      };
    };
    lfs.enable = true;
  };
}
