{ ... }:

{
  services.k3s = {
    enable = true;
    role = "server";

    # Single-node cluster (for now!)
    clusterInit = true;
  };
}
