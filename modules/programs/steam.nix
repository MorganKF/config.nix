{
  flake.modules.nixos.steam =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        unstable.protonup-qt
        unstable.gale
        unstable.vkbasalt
        lsfg-vk
        lsfg-vk-ui
        umu-launcher
      ];

      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
      };
    };
}
