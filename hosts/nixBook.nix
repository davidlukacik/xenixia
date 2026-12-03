{ inputs, self, ... }: {
    flake.nixosConfigurations.nixBook = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [

            inputs.home-manager.nixosModules.home-manager

            self.modules.nixos.core
            self.modules.nixos.audio
            self.modules.nixos.hardware
            self.modules.nixos.networking
            self.modules.nixos.boot
            self.modules.nixos.desktop

            {
                networking.hostName = "nixBook";
                # temporary stubs for hardware free eval :)
                fileSystems."/" = {
                    device = "/dev/disk/by-label/nixos";
                    fsType = "ext4";
                };

            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.dmluk = {
                imports = [
                    self.modules.homeManager.terminal
                ];
                home.stateVersion = "26.05";
            };

            }
        ];
    };
}
