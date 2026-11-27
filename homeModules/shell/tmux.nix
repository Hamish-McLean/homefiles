{
  config,
  lib,
  pkgs,
  ...
}:
let
  floaxBin = "${pkgs.tmuxPlugins.tmux-floax}/share/tmux-plugins/tmux-floax/floax.tmux";
in
{
  options = {
    tmux.enable = lib.mkEnableOption "enables tmux";
  };

  config = lib.mkIf config.tmux.enable {
    programs.tmux = {
      baseIndex = 1;
      clock24 = true;
      enable = true;
      escapeTime = 0;
      historyLimit = 10000;
      keyMode = "vi";
      mouse = true;
      shell = lib.getExe config.programs.nushell.package;
      shortcut = "Space";

      plugins = with pkgs.tmuxPlugins; [
        # battery
        better-mouse-mode
        # catppuccin
        # cpu
        # vim-tmux-navigator
        # {
        #   plugin = tmux-floax;
        #   extraConfig = ''
        #     # --- Floax Settings ---
        #     set -g @floax-width '95%'
        #     set -g @floax-height '95%'
        #     set -g @floax-border-color 'green'
        #
        #     # Toggle General Terminal (Prefix + t)
        #     bind-key t run-shell "bash ${floaxBin} '$SHELL'"
        #
        #     # Toggle Lazygit Popup (Prefix + g)
        #     bind-key g run-shell "bash ${floaxBin} 'lazygit'"
        #   '';
        # }
        {
          plugin = resurrect;
          extraConfig = ''
            set -g @resurrect-processes 'nvim'
            # set -g @resurrect-strategy-nvim 'session'

            # Post-save hook: Strips long Nix wrapper flags (--cmd lua ...) from saved sessions
            set -g @resurrect-hook-post-save-all '
              res_file=$(readlink -f ~/.local/share/tmux/resurrect/last)
              if [ -f "$res_file" ]; then
                # Strip --cmd arguments and nix store paths, leaving only "nvim"
                sed -i -E "s|/home/[^/]+/\.nix-profile/bin/nvim|nvim|g" "$res_file"
                sed -i -E "s|/nix/store/[^/]+/bin/nvim|nvim|g" "$res_file"
                sed -i -E "s|nvim --cmd [^\t]+|nvim|g" "$res_file"
              fi
            '
          '';
        }
        {
          plugin = continuum;
          extraConfig = ''
            set -g @continuum-restore 'on'
            set -g @continuum-save-interval '15'
          '';
        }
      ];

      extraConfig = ''
        set -g default-terminal "tmux-256color"
        set -as terminal-features ",xterm-kitty:RGB"

        bind Space last-window
        bind | split-window -h -c "#{pane_current_path}"
        bind - split-window -v -c "#{pane_current_path}"
        unbind '"'
        unbind %
        bind c new-window -c "#{pane_current_path}"
        bind r source-file ~/.config/tmux/tmux.conf \; display-message "Tmux config reloaded!"

        # Navigation (prefix + hjkl)
        bind-key h select-pane -L
        bind-key j select-pane -D
        bind-key k select-pane -U
        bind-key l select-pane -R

        # Maximize pane
        bind-key -r m resize-pane -Z

        set -g allow-passthrough on
        # set -ga update-environment TERM
        # set -ga update-environment TERM_PROGRAM

        # Popups
        set -g popup-border-lines rounded
        bind-key g display-popup -E -w 95% -h 95% -d "#{pane_current_path}" -T "lazygit" "lazygit"
        bind-key y display-popup -E -w 95% -h 95% -d "#{pane_current_path}" "yazi"
        # bind-key t display-popup -E -w 95% -h 95% -d "#{pane_current_path}" "$SHELL"
        bind-key t if-shell -F '#{==:#{window_name},popup-term}' {
            kill-window
        } {
            display-popup -E -w 95% -h 95% -d "#{pane_current_path}" -T "popup-term" "$SHELL"
        }
        bind-key y if-shell -F '#{e|match:yazi:#{window_name}}' {
            last-window
        } {
            if-shell 'tmux list-windows -F "#{window_name}" | grep -q "^yazi$"' {
                select-window -t :yazi
            } {
                new-window -n "yazi" -c "#{pane_current_path}" "yazi"
            }
        }

        set -g allow-rename on
        set -g renumber-windows on
        set -g status-left ""
        set -g status-left-length 100
        set -g status-right-length 100

        set -g status-right "#{E:@catppuccin_status_application}"
        set -ag status-right "#{E:@catppuccin_status_session}"
        set -ag status-right "#{E:@catppuccin_status_date_time}"
        set -ag status-right " #{continuum_status}"

        # set -g window-status-format " #I:#{b:pane_current_path} "
        # set -g window-status-current-format " #[fg=cyan,bold]#I:#{b:pane_current_path}* "
        # set -g window-status-format " #I:#{pane_current_command} "
        # set -g window-status-current-format " #[fg=cyan,bold]#I:#{pane_current_command}* "

        set -g @catppuccin_pane_status_enabled "yes"
        set -g @catppuccin_pane_border_status "yes"
        set -g @catppuccin_window_status_style "rounded"
        set -g @catppuccin_window_flags "icon" # none, icon, or text
        set -g @catppuccin_window_tabs_enabled on

        setw -g automatic-rename on
      '';
      # set -agF status-right "#{E:@catppuccin_status_cpu}"
      # set -agF status-right "#{E:@catppuccin_status_battery}"
      # set -g @catppuccin_date_time "%H:%M"
      # set -g @catppuccin_flavour 'mocha'
      # set -g @catppuccin_window_tabs_enabled on
    };

    systemd.user.services.tmux =
      let
        resurrectPkg = pkgs.tmuxPlugins.resurrect;
        tmuxBin = lib.getExe config.programs.tmux.package;
      in
      {
        Unit.Description = "Tmux background service";
        Service = {
          Type = "forking";
          ExecStart = "${tmuxBin} new-session -s init -d";
          ExecStop = pkgs.writeShellScript "tmux-stop" ''
            ${tmuxBin} run-shell ${resurrectPkg}/share/tmux-plugins/resurrect/scripts/save.sh
            ${tmuxBin} kill-server
          '';
          Restart = "on-failure";
        };
        Install.WantedBy = [ "default.target" ];
      };
  };
}
