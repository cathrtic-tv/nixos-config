{
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.8.0";
    };

    outputs = inputs: {
        nixosConfigurations = {
            "dandere" = inputs.nixpkgs.lib.nixosSystem {
                system = "x86_64-linux";
                modules = [
                    inputs.nix-flatpak.nixosModules.nix-flatpak
                    ./hosts/_common
                    ./hosts/dandere
                ];
            };
        };
    };
}
