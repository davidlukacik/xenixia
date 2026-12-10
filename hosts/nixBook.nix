{ inputs, self, ... }: {
    flake.nixosConfigurations.nixBook = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [

            inputs.home-manager.nixosModules.home-manager
            inputs.disko.nixosModules.disko

            self.modules.nixos.core
            self.modules.nixos.audio
            self.modules.nixos.hardware
            self.modules.nixos.networking
            self.modules.nixos.boot
            self.modules.nixos.desktop
            self.modules.nixos.flatpak
            self.modules.nixos.media
            self.modules.nixos.unfree
            self.modules.nixos.communication
            self.modules.nixos.office
            self.modules.nixos.study
            self.modules.nixos.utilities
            self.modules.nixos.browsers
            self.modules.nixos.dev
            self.modules.nixos.creative

            ../modules/disk-simple.nix

            {
                networking.hostName = "nixBook";
                disko.devices.disk.main.device = "/dev/nvme0n1";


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
