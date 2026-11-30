(define-module (stylix hyprland)
  
  #:export (hyprland-config hyprpaper-conf vibrance-frag))

(use-modules (srfi srfi-11)
             (stylix theme))

(define c00
  (hx "base00"))
(define c01
  (hx "base01"))
(define c02
  (hx "base02"))
(define c03
  (hx "base03"))
(define c05
  (hx "base05"))
(define c06
  (hx "base06"))
(define c08
  (hx "base08"))
(define c09
  (hx "base09"))
(define c0a
  (hx "base10"))
(define c0b
  (hx "base11"))
(define c0c
  (hx "base12"))
(define c0d
  (hx "base13"))
(define c0e
  (hx "base14"))
(define c0f
  (hx "base15"))

(define (rgba-ff c)
  (string-append "\"rgba("
                 (substring c 1) "ff)\""))
(define border-gradient
  (string-append "{ colors = { "
                 (rgba-ff c08) ", "
                 (rgba-ff c0f) " }, angle = 270 }"))

(define hyprland-config
  (string-append "hl.monitor({\n"
   "    output   = '',\n"
   "    mode     = 'preferred',\n"
   "    position = 'auto',\n"
   "    scale    = '1',\n"
   "})\n\n"

   "local terminal = 'alacritty'\n"
   "local menu     = 'rofi -show drun'\n"
   "local browser  = 'qutebrowser'\n"
   "local editor   = 'vscodium'\n"
   "local vesktop  = 'vesktop'\n"
   "local telegram = 'telegram-desktop'\n\n"

   "hl.env('BROWSER', 'qutebrowser')\n"
   "hl.env('FILE_MANAGER', 'alacritty -e yazi')
"
   "hl.env('XCURSOR_SIZE', '24')\n"
   "hl.env('HYPRCURSOR_SIZE', '24')\n"
   "hl.env('XCURSOR_THEME', 'whiteglass')\n"
   "hl.env('ELECTRON_OZONE_PLATFORM_HINT', 'wayland')
"
   "hl.env('GDK_BACKEND', 'wayland,x11,*')\n\n"

   "hl.on('hyprland.start', function ()\n"
   "    hl.exec_cmd('hyprpaper')\n"

   "    hl.exec_cmd('(i=0; while [ $i -lt 6 ]; do ashell & p=$!; sleep 12; kill -0 $p 2>/dev/null && break; wait $p 2>/dev/null; i=$((i+1)); done) >/dev/null 2>&1 &')
"
   "    hl.exec_cmd('/run/current-system/profile/bin/polkit-gnome-authentication-agent-1')
"
   "end)\n\n"

   "hl.config({\n"
   "    general = {\n"

   "        gaps_in  = 14,\n"
   "        gaps_out = 14,\n"
   "\n"
   "        border_size = 0,\n"
   "\n"
   (string-append "        col = {\n"
                  "            active_border   = "
                  border-gradient
                  ",\n"

                  "            inactive_border = "
                  (rgba-ff c02)
                  ",\n"
                  "        },\n")
   "\n"
   "        resize_on_border = true,\n"
   "        allow_tearing    = false,\n"
   "        layout           = 'dwindle',\n"
   "    },\n\n"

   "    decoration = {\n"
   "        rounding = 0,\n"
   "\n"

   "        dim_inactive = true,\n"
   "        dim_strength = 0.15,\n"
   "        dim_special  = 0.0,\n"
   "\n"

   "        shadow = {\n"
   "            enabled = true,\n"
   "        },\n"
   "\n"
   "        blur = {\n"
   "            enabled        = true,\n"
   "            size           = 10,\n"
   "            passes         = 3,\n"
   "            ignore_opacity = true,\n"
   "            contrast       = 1.17,\n"
   "            brightness     = 0.65,\n"
   "            xray           = true,\n"
   "            special        = true,\n"
   "            popups         = true,\n"
   "        },\n"
   "    },\n\n"

   "    cursor = {\n"
   "        no_hardware_cursors = true,\n"
   "        no_warps            = false,\n"
   "        inactive_timeout    = 30,\n"
   "    },\n\n"

   "    animations = {\n"
   "        enabled = true,\n"
   "    },\n"
   "})\n\n"

   "hl.curve('wind',   { type = 'bezier', points = { {0.05, 0.9}, {0.1, 1.05} } })
"
   "hl.curve('winIn',  { type = 'bezier', points = { {0.1, 1.1},  {0.1, 1.0}  } })
"
   "hl.curve('winOut', { type = 'bezier', points = { {0.3, -0.3}, {0, 1}      } })
"
   "hl.curve('liner',  { type = 'bezier', points = { {1, 1},      {1, 1}      } })
"
   "hl.curve('linear', { type = 'bezier', points = { {0.0, 0.0},  {1.0, 1.0}  } })

"

   "hl.animation({ leaf = 'windowsIn',       enabled = true, speed = 6,   bezier = 'winIn',  style = 'popin' })
"
   "hl.animation({ leaf = 'windowsOut',      enabled = true, speed = 5,   bezier = 'winOut', style = 'popin' })
"
   "hl.animation({ leaf = 'windowsMove',     enabled = true, speed = 5,   bezier = 'wind',   style = 'slide' })
"
   "hl.animation({ leaf = 'border',          enabled = true, speed = 10,  bezier = 'default' })
"
   "hl.animation({ leaf = 'borderangle',     enabled = true, speed = 100, bezier = 'linear', style = 'loop' })
"
   "hl.animation({ leaf = 'fade',            enabled = true, speed = 10,  bezier = 'default' })
"
   "hl.animation({ leaf = 'workspaces',      enabled = true, speed = 5,   bezier = 'wind' })
"
   "hl.animation({ leaf = 'windows',         enabled = true, speed = 6,   bezier = 'wind',   style = 'slide' })
"
   "hl.animation({ leaf = 'specialWorkspace', enabled = true, speed = 6,  bezier = 'default', style = 'slidefadevert -50%' })

"

   "hl.config({ dwindle = { preserve_split = true } })
"
   "hl.config({ master  = { new_status = 'master' } })
"
   "hl.config({ group   = { auto_group = false, groupbar = { enabled = false } } })

"

   "hl.config({\n"
   "    misc = {\n"
   "        force_default_wallpaper = -1,\n"
   "        disable_hyprland_logo   = true,\n"
   "        font_family             = 'JetBrains Mono NL',
"

   "        mouse_move_enables_dpms = true,\n"
   "        enable_swallow          = true,\n"
   "        swallow_regex           = '(scratch_term)|(Alacritty)|(kitty)',
"
   "        focus_on_activate       = true,\n"
   "    },\n"
   "})\n\n"

   "hl.config({\n"
   "    input = {\n"
   "        kb_layout  = 'us,ru',\n"
   "        kb_variant = '',\n"
   "        kb_model   = '',\n"
   "        kb_options = 'grp:alt_shift_toggle',
"
   "        kb_rules   = '',\n"
   "\n"
   "        follow_mouse = 1,\n"
   "        sensitivity  = 0,\n"

   "        force_no_accel = true,\n"
   "        accel_profile  = 'flat',\n"
   "\n"

   "        repeat_rate  = 50,\n"
   "        repeat_delay = 450,\n"
   "\n"
   "        touchpad = {\n"
   "            natural_scroll = false,\n"
   "        },\n"
   "    },\n"
   "})\n\n"

   "local mainMod = 'SUPER'\n\n"

   "hl.bind(mainMod .. ' + Return', hl.dsp.exec_cmd(terminal))
"
   "hl.bind(mainMod .. ' + A',      hl.dsp.exec_cmd(editor))
"
   "hl.bind(mainMod .. ' + Q',      hl.dsp.window.close())
"
   "hl.bind(mainMod .. ' + D',      hl.dsp.exec_cmd([[hyprctl clients -j | grep -q vesktop && hyprctl dispatch 'hl.dsp.workspace.toggle_special(\"scratch_chat\")' || vesktop]]))
"
   "hl.bind(mainMod .. ' + M',      hl.dsp.exec_cmd([[hyprctl clients -j | grep -q org.telegram.desktop && hyprctl dispatch 'hl.dsp.workspace.toggle_special(\"scratch_chat\")' || Telegram]]))
"

   "hl.bind(mainMod .. ' + SHIFT + E', hl.dsp.exit())
"
   "hl.bind(mainMod .. ' + V',      hl.dsp.window.float({ action = 'toggle' }))
"
   "hl.bind(mainMod .. ' + T',      hl.dsp.window.float({ action = 'toggle' }))
"
   "hl.bind(mainMod .. ' + P',      hl.dsp.window.pseudo())
"
   "hl.bind(mainMod .. ' + J',      hl.dsp.layout('togglesplit'))
"
   "hl.bind(mainMod .. ' + SPACE',  hl.dsp.window.fullscreen())
"
   "hl.bind(mainMod .. ' + SHIFT + SPACE', hl.dsp.window.fullscreen({ action = 'unset' }))
"
   "hl.bind(mainMod .. ' + TAB',    hl.dsp.exec_cmd('hyprctl dispatch cyclenext'))
"
   "hl.bind(mainMod .. ' + SUPER_L', hl.dsp.exec_cmd(menu), { release = true })

"

   "hl.bind(mainMod .. ' + left',  hl.dsp.focus({ direction = 'left' }))
"
   "hl.bind(mainMod .. ' + right', hl.dsp.focus({ direction = 'right' }))
"
   "hl.bind(mainMod .. ' + up',    hl.dsp.focus({ direction = 'up' }))
"
   "hl.bind(mainMod .. ' + down',  hl.dsp.focus({ direction = 'down' }))
"
   "hl.bind('ALT + TAB',           hl.dsp.exec_cmd('hyprctl dispatch cyclenext'))

"

   "for i = 1, 10 do\n"
   "    local key = i % 10\n"
   "    hl.bind(mainMod .. ' + ' .. key,         hl.dsp.focus({ workspace = i }))
"
   "    hl.bind(mainMod .. ' + SHIFT + ' .. key, hl.dsp.window.move({ workspace = i }))
"
   "end\n\n"

   "hl.bind(mainMod .. ' + S', hl.dsp.exec_cmd(browser))
"

   "hl.bind(mainMod .. ' + G',         hl.dsp.workspace.toggle_special('magic'))
"
   "hl.bind(mainMod .. ' + SHIFT + G', hl.dsp.window.move({ workspace = 'special:magic' }))

"

   "hl.bind(mainMod .. ' + Z', hl.dsp.exec_cmd([[hyprctl clients -j | grep -q scratch_term && hyprctl dispatch 'hl.dsp.workspace.toggle_special(\"scratch\")' || alacritty --class scratch_term]]))

"
   "hl.bind(mainMod .. ' + F', hl.dsp.exec_cmd([[hyprctl clients -j | grep -q scratch_yazi && hyprctl dispatch 'hl.dsp.workspace.toggle_special(\"scratch_yazi\")' || alacritty --class scratch_yazi -e yazi]]))

"

   "hl.bind(mainMod .. ' + PRINT',        hl.dsp.exec_cmd('grim'))
"
   "hl.bind('SHIFT + PRINT',              hl.dsp.exec_cmd('grim -g \"$(slurp)\"'))
"
   "hl.bind('CTRL + PRINT',               hl.dsp.exec_cmd('grim - | wl-copy'))
"
   "hl.bind('CTRL + SHIFT + PRINT',       hl.dsp.exec_cmd('grim -g \"$(slurp)\" - | wl-copy'))
"
   "hl.bind(mainMod .. ' + C',            hl.dsp.exec_cmd('hyprpicker -a'))
"
   "hl.bind('CTRL + ALT + DELETE',        hl.dsp.exec_cmd('hyprctl kill'))

"

   "hl.bind(mainMod .. ' + mouse_down', hl.dsp.focus({ workspace = 'e+1' }))
"
   "hl.bind(mainMod .. ' + mouse_up',   hl.dsp.focus({ workspace = 'e-1' }))
"
   "hl.bind(mainMod .. ' + mouse:272', hl.dsp.window.drag(),   { mouse = true })
"
   "hl.bind(mainMod .. ' + mouse:273', hl.dsp.window.resize(), { mouse = true })

"

   "hl.bind('XF86AudioRaiseVolume', hl.dsp.exec_cmd('wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+'), { locked = true, repeating = true })
"
   "hl.bind('XF86AudioLowerVolume', hl.dsp.exec_cmd('wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-'),      { locked = true, repeating = true })
"
   "hl.bind('XF86AudioMute',        hl.dsp.exec_cmd('wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle'),     { locked = true, repeating = true })
"
   "hl.bind('XF86MonBrightnessUp',  hl.dsp.exec_cmd('brightnessctl -e4 -n2 set 5%+'),                  { locked = true, repeating = true })
"
   "hl.bind('XF86MonBrightnessDown',hl.dsp.exec_cmd('brightnessctl -e4 -n2 set 5%-'),                  { locked = true, repeating = true })

"

   "hl.window_rule({\n"
   "    name  = 'fix-xwayland-drags',\n"
   "    match = { class = '^$', title = '^$', xwayland = true, float = true, fullscreen = false, pin = false },
"
   "    no_focus = true,\n"
   "})\n\n"

   "hl.window_rule({\n"
   "    name  = 'scratch-term',\n"
   "    match = { class = '^(scratch_term)$' },
"
   "    float = true,\n"
   "    size  = '80% 85%',\n"
   "    center = true,\n"
   "    workspace = 'special:scratch',\n"
   "})\n\n"

   "hl.window_rule({\n"
   "    name  = 'scratch-yazi',\n"
   "    match = { class = '^(scratch_yazi)$' },
"
   "    float = true,\n"
   "    size  = '80% 85%',\n"
   "    center = true,\n"
   "    workspace = 'special:scratch_yazi',\n"
   "})\n\n"

   "hl.window_rule({\n"
   "    name  = 'filechoose-yazi',\n"
   "    match = { class = '^(filechoose_yazi)$' },
"
   "    float = true,\n"
   "    size  = '80% 85%',\n"
   "    center = true,\n"
   "})\n\n"

   "hl.window_rule({\n"
   "    name  = 'scratch-chat-vesktop',\n"
   "    match = { class = '^(vesktop)$' },\n"
   "    float = true,\n"
   "    size  = '85% 90%',\n"
   "    center = true,\n"
   "    workspace = 'special:scratch_chat',\n"

   "    opacity = 0.63,\n"
   "})\n\n"

   "hl.window_rule({\n"
   "    name  = 'scratch-chat-telegram',\n"
   "    match = { class = '^(org.telegram.desktop)$' },
"
   "    float = true,\n"
   "    size  = '85% 90%',\n"
   "    center = true,\n"
   "    workspace = 'special:scratch_chat',\n"
   "})\n\n"

   "hl.layer_rule({\n"
   "    name  = 'rofi-blur',\n"
   "    match = { namespace = '^rofi$' },\n"
   "    ignore_alpha = 0.0,\n"
   "})\n"))

(define hyprpaper-conf
  (string-append "splash = false\n\n"
                 "wallpaper {\n"
                 "    monitor = eDP-1\n"
                 "    path    = ~/.config/hypr/wallpaper.jpg
"
                 "    fit_mode = cover\n"
                 "}\n\n"
                 "wallpaper {\n"
                 "    monitor = HDMI-A-1\n"
                 "    path    = ~/.config/hypr/wallpaper.jpg
"
                 "    fit_mode = cover\n"
                 "}\n"))

(define vibrance-frag
  (string-append "#version 320 es\n"
   "precision highp float;\n"
   "in vec2 v_texcoord;\n"
   "uniform sampler2D tex;\n"
   "uniform float vibrance;\n"
   "layout(location = 0) out vec4 fragColor;

"
   "void main() {\n"
   "    vec4 pixColor = texture(tex, v_texcoord);
"
   "    float luma = dot(pixColor.rgb, vec3(0.299, 0.587, 0.114));
"
   "    vec3 vibrant = mix(vec3(luma), pixColor.rgb, 1.25);
"
   "    fragColor = vec4(clamp(vibrant, 0.0, 1.0), pixColor.a);
"
   "}\n"))
