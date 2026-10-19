_: {
  # Apps
  "Mod+Return" = "spawn:kitty";
  "Mod+Shift+Return" = "spawn:firefox";
  # "Mod+Space" = "spawn:walker";

  # Noctalia
  "Mod" = "spawn:noctalia msg panel-toggle launcher";
  "Mod+Ctrl+Alt+C" = "spawn:noctalia msg caffeine-toggle";
  "Mod+Ctrl+Alt+L" = "spawn:noctalia msg session lock";
  "Mod+Ctrl+Alt+S" = "spawn:noctalia msg settings-toggle";
  "Mod+Escape" = "spawn:noctalia msg panel-toggle session";
  "Mod+V" = "spawn:noctalia msg panel-toggle clipboard";

  # Focus
  "Mod+Left" = "window-focus-or-output-left";
  "Mod+Right" = "window-focus-or-output-right";
  "Mod+Up" = "window-focus-or-workspace-up";
  "Mod+Down" = "window-focus-or-workspace-down";
  "Mod+WheelUp" = "window-focus-or-output-left";
  "Mod+WheelDown" = "window-focus-or-output-right";
  "Mod+Shift+WheelUp" = "window-focus-or-workspace-up";
  "Mod+Shift+WheelDown" = "window-focus-or-workspace-down";

  # Move & size
  "Mod+Ctrl+Left" = "window-move-or-output-left";
  "Mod+Ctrl+Right" = "window-move-or-output-right";
  "Mod+Ctrl+Up" = "window-move-or-workspace-up";
  "Mod+Ctrl+Down" = "window-move-or-workspace-down";
  "Mod+Ctrl+WheelUp" = "window-move-or-output-left";
  "Mod+Ctrl+WheelDown" = "window-move-or-output-right";
  "Mod+Ctrl+Shift+WheelUp" = "window-move-or-workspace-up";
  "Mod+Ctrl+Shift+WheelDown" = "window-move-or-workspace-down";

  # Windows
  "Mod+F" = "window-toggle-maximize";
  "Mod+Shift+F" = "window-toggle-fullscreen";
  "Mod+Q" = "window-close";

  # Scratchpad
  "Mod+Shift+Space" = "window-move-to-scratchpad";
  "Mod+Space" = "scratchpad-toggle";
  "Mod+Ctrl+Space" = "window-restore-from-scratchpad";
  "Mod+Tab" = "scratchpad-focus-next";
  "Mod+Alt+Space" = "scratchpad-window-show-next";
  "Mod+Alt+Shift+Space" = "scratchpad-window-show-previous";

  # System
  "Mod+F1" = "cheatsheet-toggle";

  # Buttons
  "XF86AudioMute" = "spawn:wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
  "XF86AudioLowerVolume" = "spawn:wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05-";
  "Ctrl+XF86AudioLowerVolume" = "spawn:wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.01-";
  "XF86AudioRaiseVolume" = "spawn:wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05+";
  "Ctrl+XF86AudioRaiseVolume" = "spawn:wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.01+";
  "XF86MonBrightnessDown" = "spawn:brightnessctl set 10%-";
  "XF86MonBrightnessUp" = "spawn:brightnessctl set 10%+";
  "XF86Tools" = "spawn:noctalia msg settings-toggle";
}
