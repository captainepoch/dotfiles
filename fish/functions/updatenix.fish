function updatenix --description 'Update the flake and rebuild the system'
    nix flake update --flake $NIXOS_REPO
    and sudo nixos-rebuild switch --flake $NIXOS_REPO --show-trace
    #and sudo reboot
end
