{
  description = "Homelab NixOS config";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      disko,
      ...
    }:
    let
      system = "x86_64-linux";
      hosts = [
        "homelab-0"
      ];
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      nixosConfigurations = nixpkgs.lib.genAttrs hosts (
        name:

        nixpkgs.lib.nixosSystem {
          inherit system;

          modules = [
            ./configuration.nix
            ./disko-config.nix
            ./hosts/${name}/configuration.nix
            ./hosts/${name}/hardware-configuration.nix

            disko.nixosModules.disko

            {
              networking.hostName = name;
              system.stateVersion = "27.05";
            }
          ];
        }
      );
    };
}
