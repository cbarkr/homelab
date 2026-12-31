{
  description = "Dev shell for the homelab";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs =
    inputs:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      forAllSystems = inputs.nixpkgs.lib.genAttrs systems;

      pkgsFor = system: inputs.nixpkgs.legacyPackages.${system};
    in
    {
      formatter = forAllSystems (system: (pkgsFor system).nixfmt-tree);

      devShells = forAllSystems (
        system: with pkgsFor system; {
          default = mkShell {
            packages = [
              # Kubernetes cluster management
              kubectl
              kubernetes-helm
              helmfile
              k9s
              kubectx

              # Kubernetes manifest management
              kustomize
              kubeconform

              # Kubernetes secrets management
              sops
              age
            ];
          };
        }
      );
    };
}
