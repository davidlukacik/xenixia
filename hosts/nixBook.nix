{ inputs, self, ... }: {
    flake.nixosConfigurations.nixBook = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
            self.modules.nixos.core
            {
                networking.hostName = "nixBook";
                # temporary stubs for hardware free eval :)
                boot.loader.systemd-boot.enable = true;
                fileSystems."/" = {
                    device = "/dev/disk/by-label/nixos";
                    fsType = "ext4";
                };
            };
        ];
    };
}
