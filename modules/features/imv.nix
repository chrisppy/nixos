{ inputs, ... }:
{
  # A wrapped imv, colored from base24-themes.
  flake.modules.nixos.pc =
    { config, ... }:
    {
      imports = [ inputs.nix-wrapper-modules.nixosModules.imv ];

      wrappers.imv = {
        enable = true;
        imports = [ inputs.base24-themes.wrapperModules.imv ];
        base24 = { inherit (config.base24) theme; };
      };
    };
}
