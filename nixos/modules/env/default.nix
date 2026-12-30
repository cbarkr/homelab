{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    k3s
    git
  ];
}
