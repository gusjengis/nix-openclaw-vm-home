{
  config,
  pkgs,
  lib,
  ...
}:

{
  # @OpenClaw This file just calls the symlink script, which ensuers that files are placed in the correct location, while keeping them in this folder for proper syncing/version control
  home.activation.symlink = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    bash "$HOME/nix-openclaw-vm-home/scripts/symlink.sh"
  '';
}
