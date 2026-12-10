{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      ioskeley-mono.nf
      ioskeley-mono.term-nf
    ];
    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "IoskeleyMono Nerd Font Mono" ];
        sansSerif = [ "IoskeleyMono Nerd Font Mono" ];
        monospace = [ "IoskeleyMonoTerm Nerd Font Mono" ];
      };
    };
  };
}
