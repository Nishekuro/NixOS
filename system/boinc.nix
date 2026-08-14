{ pkgs, ... }:
{
  services.boinc.enable = true;

  systemd.services.boinc-attach-rosetta = {
    description = "Attach BOINC to Rosetta@home";
    after = [ "boinc.service" ];
    wants = [ "boinc.service" ];
    wantedBy = [ "multi-user.target" ];
    unitConfig.ConditionPathExists = "/var/lib/boinc/rosetta.env";
    serviceConfig = {
      Type = "oneshot";
      User = "boinc";
      EnvironmentFile = "/var/lib/boinc/rosetta.env";
      ExecStart = "${pkgs.boinc}/bin/boinccmd --project_attach https://boinc.bakerlab.org/rosetta/ $ROSETTA_KEY";
    };
  };

  systemd.services.boinc-attach-wcg = {
    description = "Attach BOINC to World Community Grid via lookup";
    after = [ "boinc.service" ];
    wants = [ "boinc.service" ];
    wantedBy = [ "multi-user.target" ];
    unitConfig.ConditionPathExists = "/var/lib/boinc/wcg.env";
    serviceConfig = {
      Type = "oneshot";
      User = "boinc";
      EnvironmentFile = "/var/lib/boinc/wcg.env";
      # lookup_account возвращает authenticator и сразу привязывает проект
      ExecStart = "${pkgs.boinc}/bin/boinccmd --lookup_account https://www.worldcommunitygrid.org/ $WCG_EMAIL $WCG_PASSWORD";
    };
  };
  systemd.services.boinc-attach-gerasim = {
    description = "Attach BOINC to Gerasim@Home";
    after = [ "boinc.service" ];
    wants = [ "boinc.service" ];
    wantedBy = [ "multi-user.target" ];
    unitConfig.ConditionPathExists = "/var/lib/boinc/gerasim.env";
    serviceConfig = {
      Type = "oneshot";
      User = "boinc";
      EnvironmentFile = "/var/lib/boinc/gerasim.env";
      ExecStart = "${pkgs.boinc}/bin/boinccmd --project_attach https://gerasim.boinc.ru/ $GERASIM_KEY";
    };
  };

  security.sudo-rs.extraConfig = ''
    n ALL=(boinc) NOPASSWD: /run/current-system/sw/bin/sh
  '';

  # Если классический sudo
  # security.sudo.extraConfig = ''
  #   n ALL=(boinc) NOPASSWD: /run/current-system/sw/bin/sh
  # '';

}
