function cleannix --description 'Collect garbage and delete old generations'
    sudo nix-store --gc && sudo nix-collect-garbage -d
end
