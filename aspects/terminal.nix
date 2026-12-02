{ ... }: {
    flake.modules.nixos.terminal = { pkgs, ... }: {
        programs.zsh.enable = true;
    };

    flake.modules.homeManager.terminal = { pkgs, ... }: {
        programs.kitty.enable = true;

        programs.helix = {
            enable = true;
            defaultEditor = true;
        };

        programs.yazi.enable = true;

        programs.zsh = {
            enable = true;
            enableCompletion = true;
            oh-my-zsh = {
                enable = true;
                plugins = [ "git" "sudo" ];
            };
        };

        programs.starship = {
            enable = true;
            enableZshIntegration = true;
        };

        home.packages = with pkgs; [
            nh
            alejandra
        ];
    };
}
