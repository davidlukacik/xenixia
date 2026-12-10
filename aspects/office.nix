{ inputs, ... }: {
    flake.modules.nixos.office = { pkgs, ... }: {
        home-manager.users.dmluk.home.packages = with pkgs; [
            obsidian
            super-productivity
            thunderbird
            libreoffice
            inputs.lux.packages.${pkgs.stdenv.hostPlatform.system}.lux-desktop
        ];
    };
}
