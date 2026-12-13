{
  flake.modules.homeManager.comms =
    { lib, pkgs, ... }:
    {
      home.packages = with pkgs; [
        unstable.vesktop
        signal-desktop
      ] ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
        teamspeak6-client
      ];
    };
}
