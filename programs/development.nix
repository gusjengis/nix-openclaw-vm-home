{
  config,
  pkgs,
  stable,
  PC,
  lib,
  ...
}:

{
  home.packages =
    with pkgs;
    [
      openssl
      opencode
    ]
    ++ lib.optionals config.dev.enable [
      cloc
      rustup
      stable.nodejs_24
    ];
}
