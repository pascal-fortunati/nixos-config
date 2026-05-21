{ config, pkgs, ... }:

{
  xdg.configFile."hypr/hyprland.conf".text = ''
    $mod = SUPER
    $terminal = kitty
    $menu = wofi --show drun
    $browser = google-chrome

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
      gaps_out = 16
      border_size = 2
      col.active_border = rgb(89b4fa) rgb(f5c2e7) 45deg
      col.inactive_border = rgb(313244)
      layout = dwindle
    }

    decoration {
      rounding = 10
      blur {
        enabled = true
        size = 6
        passes = 2
      }
      drop_shadow = true
      shadow_range = 12
      shadow_render_power = 3
      col.shadow = rgba(1e1e2ecc)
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

    bind = $mod, Return, exec, $terminal
    bind = $mod, D, exec, $menu
    bind = $mod, B, exec, $browser
    bind = $mod, Q, killactive
    bind = $mod, F, fullscreen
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
      background: rgba(30, 30, 46, 0.9);
      border-bottom: 1px solid #313244;
    }

    #workspaces button {
      padding: 0 8px;
      margin: 4px 2px;
      background: #313244;
      border-radius: 6px;
    }

    #workspaces button.active {
      background: #89b4fa;
    }

    #clock,
    #network,
    #pulseaudio,
    #battery,
    #tray {
      background: #1e1e2e;
      padding: 0 10px;
      margin: 4px 2px;
      border-radius: 6px;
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
      background-color: #1e1e2e;
      border: 2px solid #89b4fa;
      border-radius: 12px;
    }

    #input {
      margin: 8px;
      padding: 8px;
      border-radius: 8px;
      background-color: #313244;
      color: #cdd6f4;
    }

    #entry {
      padding: 6px 10px;
      border-radius: 8px;
    }

    #entry:selected {
      background-color: #f5c2e7;
      color: #1e1e2e;
    }
  '';
}
