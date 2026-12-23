{
  flake.nixosModules.syncthing = { username, ... }: {
    services.syncthing = {
      enable = true;
      openDefaultPorts = true;
      user = "${username}";
      dataDir = "/home/${username}/Share/"; # Might not be configured properly?
    };
  };
}
