{ config, pkgs, ... }:

{
  xdg.configFile."hypr/hyprland.conf".text = ''
    $mod = ALT
    $terminal = kitty
    $menu = wofi --show drun
    $browser = google-chrome

    env = WLR_RENDERER_ALLOW_SOFTWARE,1
    env = WLR_NO_HARDWARE_CURSORS,1

    monitor = ,preferred,auto,1

    input {
      kb_layout = fr
      follow_mouse = 1
      touchpad {
        natural_scroll = true
      }
    }

    general {
      gaps_in = 8
      gaps_out = 18
      border_size = 2
      col.active_border = rgb(89b4fa) rgb(cba6f7) 45deg
      col.inactive_border = rgb(1e1e2e)
      layout = dwindle
    }

    decoration {
      rounding = 12
      blur {
        enabled = true
        size = 7
        passes = 3
      }
      shadow {
        enabled = true
        range = 16
        render_power = 4
        color = rgba(0f0f1bcc)
      }
    }

    animations {
      enabled = true
      bezier = catppuccin, 0.25, 0.9, 0.1, 1.0
      animation = windows, 1, 6, catppuccin
      animation = fade, 1, 6, catppuccin
      animation = workspaces, 1, 5, catppuccin
    }

    dwindle {
      pseudotile = true
      preserve_split = true
    }

    master {
      new_status = master
    }

    exec-once = waybar
    exec-once = hyprpaper
    exec-once = swaync
    exec-once = hypridle

    bind = $mod, Return, exec, $terminal
    bind = $mod, D, exec, $menu
    bind = $mod, B, exec, $browser
    bind = $mod, Q, killactive
    bind = $mod, F, fullscreen
    bind = $mod, L, exec, hyprlock
    bind = $mod, M, exit

    bind = $mod, left, movefocus, l
    bind = $mod, right, movefocus, r
    bind = $mod, up, movefocus, u
    bind = $mod, down, movefocus, d

    bind = $mod SHIFT, left, movewindow, l
    bind = $mod SHIFT, right, movewindow, r
    bind = $mod SHIFT, up, movewindow, u
    bind = $mod SHIFT, down, movewindow, d

    bind = $mod, 1, workspace, 1
    bind = $mod, 2, workspace, 2
    bind = $mod, 3, workspace, 3
    bind = $mod, 4, workspace, 4
    bind = $mod, 5, workspace, 5
    bind = $mod SHIFT, 1, movetoworkspace, 1
    bind = $mod SHIFT, 2, movetoworkspace, 2
    bind = $mod SHIFT, 3, movetoworkspace, 3
    bind = $mod SHIFT, 4, movetoworkspace, 4
    bind = $mod SHIFT, 5, movetoworkspace, 5
  '';

  xdg.configFile."hypr/hyprpaper.conf".text = ''
    preload = /home/zeigadis/.config/hypr/wallpaper.png
    wallpaper = ,/home/zeigadis/.config/hypr/wallpaper.png
    splash = false
  '';

  xdg.configFile."hypr/hypridle.conf".text = ''
    general {
      lock_cmd = hyprlock
      before_sleep_cmd = hyprlock
      after_sleep_cmd = hyprctl dispatch dpms on
    }

    listener {
      timeout = 300
      on-timeout = hyprlock
    }

    listener {
      timeout = 600
      on-timeout = hyprctl dispatch dpms off
      on-resume = hyprctl dispatch dpms on
    }
  '';

  xdg.configFile."hypr/hyprlock.conf".text = ''
    background {
      path = /home/zeigadis/.config/hypr/wallpaper.png
      blur_passes = 3
      blur_size = 6
    }

    input-field {
      size = 320, 60
      outline_thickness = 2
      dots_size = 0.3
      dots_spacing = 0.3
      dots_center = true
      font_color = rgb(cdd6f4)
      outer_color = rgb(89b4fa)
      inner_color = rgb(11111b)
      check_color = rgb(cba6f7)
      fail_color = rgb(f38ba8)
      rounding = 12
      position = 0, -120
      halign = center
      valign = center
      placeholder_text = <span foreground=\"##cdd6f4\">Password</span>
    }

    label {
      text = $TIME
      font_size = 56
      color = rgb(cdd6f4)
      position = 0, 120
      halign = center
      valign = center
    }
  '';

  xdg.configFile."waybar/config".text = ''
    {
      "layer": "top",
      "position": "top",
      "height": 30,
      "spacing": 8,
      "modules-left": ["hyprland/workspaces"],
      "modules-center": ["clock"],
      "modules-right": ["network", "pulseaudio", "battery", "tray"],
      "clock": {
        "format": "{:%a %d %b  %H:%M}"
      },
      "network": {
        "format-wifi": "  {signalStrength}%",
        "format-ethernet": "󰈁  {ipaddr}",
        "format-disconnected": "  offline"
      },
      "pulseaudio": {
        "format": "  {volume}%",
        "format-muted": "  muted"
      },
      "battery": {
        "format": "  {capacity}%",
        "format-charging": "  {capacity}%"
      }
    }
  '';

  xdg.configFile."waybar/style.css".text = ''
    * {
      font-family: "JetBrainsMono Nerd Font", "Noto Sans";
      font-size: 12px;
      color: #cdd6f4;
    }

    window#waybar {
      background: rgba(17, 17, 27, 0.9);
      border-bottom: 1px solid #313244;
    }

    #workspaces button {
      padding: 0 8px;
      margin: 4px 2px;
      background: #1e1e2e;
      border-radius: 8px;
      box-shadow: 0 0 6px rgba(137, 180, 250, 0.2);
    }

    #workspaces button.active {
      background: #89b4fa;
      color: #11111b;
      box-shadow: 0 0 10px rgba(137, 180, 250, 0.6);
    }

    #clock,
    #network,
    #pulseaudio,
    #battery,
    #tray {
      background: #11111b;
      padding: 0 10px;
      margin: 4px 2px;
      border-radius: 8px;
      border: 1px solid #313244;
      box-shadow: 0 0 10px rgba(203, 166, 247, 0.18);
    }
  '';

  xdg.configFile."wofi/config".text = ''
    show = drun
    prompt = Search
    width = 420
    height = 320
    lines = 8
    layer = top
    allow_images = true
  '';

  xdg.configFile."wofi/style.css".text = ''
    window {
      background-color: #11111b;
      border: 2px solid #89b4fa;
      border-radius: 14px;
      box-shadow: 0 0 16px rgba(137, 180, 250, 0.45);
    }

    #input {
      margin: 8px;
      padding: 8px;
      border-radius: 8px;
      background-color: #1e1e2e;
      color: #cdd6f4;
    }

    #entry {
      padding: 6px 10px;
      border-radius: 8px;
    }

    #entry:selected {
      background-color: #cba6f7;
      color: #11111b;
    }
  '';

  xdg.configFile."swaync/config.json".text = ''
    {
      "positionX": "right",
      "positionY": "top",
      "layer": "overlay",
      "control-center-layer": "top",
      "notification-icon-size": 48,
      "notification-body-image-height": 120,
      "notification-body-image-width": 200,
      "timeout": 6
    }
  '';

  xdg.configFile."swaync/style.css".text = ''
    * {
      font-family: "JetBrainsMono Nerd Font", "Noto Sans";
      color: #cdd6f4;
    }

    .notification {
      background: #11111b;
      border: 1px solid #313244;
      border-radius: 12px;
      box-shadow: 0 0 12px rgba(137, 180, 250, 0.25);
      padding: 12px;
    }

    .summary {
      font-size: 14px;
      font-weight: 700;
    }

    .body {
      font-size: 12px;
      color: #bac2de;
    }
  '';
}
