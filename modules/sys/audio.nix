{ pkgs, ... }:

{
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  services.jack = {
    jackd.enable = false;
    alsa.enable = false;
    loopback = {
      enable = true;
    };
  };

  environment.systemPackages = [
    pkgs.playerctl
    pkgs.pipewire
    pkgs.pipewire.jack
    pkgs.jack-example-tools
  ];

}
