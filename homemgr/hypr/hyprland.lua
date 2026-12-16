
-- Env
local Env = {
    XCURSOR_SIZE = "24";
    HYPRCURSOR_SIZE = "24";
    --QT_QPA_PLATFORMTHEME = "qt6ct";
    --GTK_THEME = "Adwaita:dark";
}

-- Startup
local StartupCommands = {
    "hyprpaper";
    "noctalia";
    --"/usr/lib/polkit-kde-authentication-agent-1 &";
    --"ashell";
    "systemctl --user restart xdg-desktop-portal-hyprland";
    --"systemctl --user start hyprpolkitagent";
    "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP";
    "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP";
}

-- Keybinds
local Keybinds = {
    main = "SUPER";
    binds = {
        {"C", hl.dsp.window.close()};
        {"V", hl.dsp.window.float({ action = "toggle" })};
        {"J", hl.dsp.layout("togglesplit")};
        {"F", hl.dsp.window.fullscreen({ action = "toggle" })};
        {"M", hl.dsp.exit()};
    };

    apps = {
        {"E", "dolphin"};
        {"R", "fuzzel"};
        {"Q", "kitty"};
        {"S", "spotify-launcher"};
        {"D", "discord"};
        {"Z", "brave"};
        {"X", "code"};
        {"N", "nmrs-gui --toggle --app-id nmrs-popup --layout compact"};

        {"L", "hyprlock"};
        {"SHIFT + L", "systemctl poweroff"};
    }
}

-- Modules
require("hyprland.moniters")
require("hyprland.startup")(StartupCommands)
require("hyprland.env")(Env)
require("hyprland.binds")(Keybinds)
require("hyprland.looks")
require("hyprland.window_rules")