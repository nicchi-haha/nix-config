{
  flake.nixosModules.oom-mitigations = {
    services.earlyoom = {
      enable = true;
      freeMemThreshold = 5;
      freeMemKillThreshold = 2;
      freeSwapThreshold = 10;
      freeSwapKillThreshold = 5;
    };
  };
}
