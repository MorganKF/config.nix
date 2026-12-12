{
  flake.modules.homeManager.comms =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        teamspeak6-client
        unstable.vesktop
        signal-desktop
      ];
    };
}
