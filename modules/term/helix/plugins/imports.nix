{ inputs, ... }:
{
  flake.modules.homeManager.base.imports = [
    inputs.rebar.homeManagerModules.rebar
  ];
}
