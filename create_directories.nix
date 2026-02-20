{
  config,
  pkgs,
  lib,
  ...
}:

{
  home.activation.createDirs = lib.hm.dag.entryBefore [ "syncRepos" ] ''
    # @OpenClaw This is where you should declare any directories you want to ensure exist.
    # Ex: mkdir -p ~/Documents
  '';
}
