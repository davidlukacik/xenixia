{ ... }: {
  flake.modules.nixos.virtualization = { ... }: {
    # The background service that actually runs the VMs (QEMU/KVM)
    virtualisation.libvirtd.enable = true;

    # The graphical app for managing VMs
    programs.virt-manager.enable = true;

    # Lets dmluk manage VMs without sudo
    users.users.dmluk.extraGroups = [ "libvirtd" ];

    # Optional: makes virt-manager connect to the system VM service automatically
    home-manager.users.dmluk.dconf.settings = {
      "org/virt-manager/virt-manager/connections" = {
        autoconnect = [ "qemu:///system" ];
        uris = [ "qemu:///system" ];
      };
    };
  };
}
