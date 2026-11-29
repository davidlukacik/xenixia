{
    description = "xenixia - a reproducible and humanistic NixOS infrastructure";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

        flake-parts.url = "github:hercules-ci/flake-parts";
    };

    outputs = inputs @ { flake-parts, ... }:
        flake-parts.lib.mkFlake { inherit inputs; } {
            systems = [ "x86_64-linux" ];

            # future host files and aspects live here!
            imports = [
                ./aspects/core.nix
            ];
        };
}
