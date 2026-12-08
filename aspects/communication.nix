{ inputs, ... }: {
    flake.modules.nixos.communication = { pkgs, ... }: {
        home-manager.users.dmluk.home.packages = [ pkgs.vesktop pkgs.beeper ];
    };
}
