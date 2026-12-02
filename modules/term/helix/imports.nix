{ inputs, ... }:
{
  # rebar's NixOS module: one wrapped hx with config.toml, languages.toml,
  # init.scm, plugins and the theme baked in, instead of Home Manager writing
  # them into ~/.config/helix.
  flake.modules.nixos.base.imports = [
    inputs.rebar.nixosModules.rebar
  ];
}
