{ inputs, pkgs, ... }: {
  systemd.user.services.bar = {
    Unit = {
      Description = "Guido Bar";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${inputs.bar.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/bar";
      Restart = "on-failure";
      RestartSec = 1;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
