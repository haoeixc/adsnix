{
  description = "Minimal ARM64 NixOS rootfs for DroidSpaces";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { self, nixpkgs }:
    {
      nixosConfigurations.droidspaces = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./configuration.nix ];
      };
    };
}
