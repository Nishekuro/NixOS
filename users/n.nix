{pkgs, ...}: {
  home.username = "n";
  home.homeDirectory = "/home/n";
  # users/n.nix — замени ВЕСЬ блок boinc на этот

  home.packages = with pkgs; [];
  programs.nushell.extraConfig = ''
    def "boinc status" [] {
      sudo -u boinc sh -c "cd /var/lib/boinc && boinccmd --get_project_status"
    }

    def "boinc tasks" [] {
      sudo -u boinc sh -c "cd /var/lib/boinc && boinccmd --get_tasks"
    }

    def "boinc active" [] {
      sudo -u boinc sh -c "cd /var/lib/boinc && boinccmd --get_simple_gui_info"
    }

    def "boinc state" [] {
      sudo -u boinc sh -c "cd /var/lib/boinc && boinccmd --get_state"
    }

    def "boinc credit" [] {
      sudo -u boinc sh -c "cd /var/lib/boinc && boinccmd --get_project_status"
        | lines
        | where $it =~ "name:|credit|jobs succeeded"
    }

    def "boinc start" [] { sudo systemctl start boinc }
    def "boinc stop" [] { sudo systemctl stop boinc }
    def "boinc restart" [] { sudo systemctl restart boinc }

    def "boinc logs" [--follow (-f), --lines (-n): int = 50] {
      if $follow {
        sudo journalctl -u boinc -f
      } else {
        sudo journalctl -u boinc -n $lines --no-pager
      }
    }

    def "boinc cpu" [] {
      ps | where name =~ "boinc|rosetta|wcgrid|gerasim" | select pid name cpu mem
    }

    def "boinc gpu" [] {
      nvidia-smi --query-compute-apps=pid,name,used_memory --format=csv,noheader | lines
    }
  '';
}
