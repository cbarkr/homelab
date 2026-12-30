# Homelab #

## Goals ##

- Declarative, version-controlled, and repeatable deployments
- Cost-effective and private self-hosted services
- Learn something new!

## Layout ##

```
.
├── kubernetes # K3s manifests / helmfiles
└── nixos      # Nix flakes
```

## Installation ##

### NixOS ###

1. Follow the [installation instructions](./nixos/README.md#installation)
2. For each node, configure on your router:
    1. A DHCP reservation
    2. A DNS host mapping from `<hostname>.home.arpa` to its (reserved) IP address

### Kubernetes ###

- [ ] TODO!
