{ inputs, ... }: {
  flake.modules.nixos.desktop = { pkgs, ... }: {
    imports = [ inputs.luciole.nixosModules.default ];

    # compositors... both for now, needs testing. but umbriel may have better integration with the rest of the shell, which is neat!
    programs.umbriel.enable = true;
    programs.mango.enable = true;

    programs.noctalia.enable = true;
    programs.noctalia.systemd.enable = true;
    programs.noctalia.recommendedServices.enable = true;

    # greeter/log in screen
    services.displayManager.noctalia-greeter.enable = true;

    # file manager... maybe also yazi?
    programs.luciole.enable = true;
    services.gvfs.enable = true;
  };
}
