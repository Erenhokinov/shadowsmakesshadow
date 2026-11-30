(define-module (stylix theme)
  
  #:use-module (guix download)
  #:use-module (guix packages)
  #:export (base00 base01
                   base02
                   base03
                   base04
                   base05
                   base06
                   base07
                   base08
                   base09
                   base10
                   base11
                   base12
                   base13
                   base14
                   base15
                   colors
                   hx
                   rgb-of
                   brightness
                   theme-wallpaper
                   ashell-config-toml
                   vscodium-theme-json
                   vscodium-theme-package-json
                   vscodium-settings-json))

(define base00
  "2c001e")
(define base01
  "411934")
(define base02
  "56334b")
(define base03
  "6b4c61")
(define base04
  "806678")
(define base05
  "957f8e")
(define base06
  "dfe2e5")
(define base07
  "a08c99")
(define base08
  "e95420")
(define base09
  "f7c3b1")
(define base10
  "aec795")
(define base11
  "95c7a4")
(define base12
  "95aea1")
(define base13
  "772953")
(define base14
  "7e4770")
(define base15
  "c79595")

(define colors
  `(("base00" unquote base00)
    ("base01" unquote base01)
    ("base02" unquote base02)
    ("base03" unquote base03)
    ("base04" unquote base04)
    ("base05" unquote base05)
    ("base06" unquote base06)
    ("base07" unquote base07)
    ("base08" unquote base08)
    ("base09" unquote base09)
    ("base10" unquote base10)
    ("base11" unquote base11)
    ("base12" unquote base12)
    ("base13" unquote base13)
    ("base14" unquote base14)
    ("base15" unquote base15)
    ("base0A" unquote base10)
    ("base0B" unquote base11)
    ("base0C" unquote base12)
    ("base0D" unquote base13)
    ("base0E" unquote base14)
    ("base0F" unquote base15)))

(define (color name)
  (cdr (assoc name colors)))

(define (hx name)
  (string-append "#"
                 (color name)))

(define (rgb-of name)
  (let ((h (color name)))
    (values (string->number (substring h 0 2) 16)
            (string->number (substring h 2 4) 16)
            (string->number (substring h 4 6) 16))))

(define (brightness hex f)
  (define (chan i)
    (let* ((s (substring hex i
                         (+ i 2)))
           (v (inexact->exact (min 255
                                   (max 0
                                        (round (* f
                                                  (string->number s 16)))))))
           (h (number->string v 16)))
      (if (< (string-length h) 2)
          (string-append "0" h) h)))
  (string-append "#"
                 (chan 1)
                 (chan 3)
                 (chan 5)))

(define theme-wallpaper
  (origin
    (method url-fetch)
    (uri
     "https://images.hdqwalls.com/download/sea-of-dreamscape-r4-1920x1080.jpg")
    (file-name "ubuntu-wallpaper.jpg")
    (sha256 (base32 "1kv7yvrx59sfx2s9bmlb0v74mfgdd0f4slhhzc8agip016wzassv"))))

(define ashell-config-toml
  (string-append "outputs = \"All\"\n"
                 "position = \"Top\"\n\n"
                 "[modules]\n"
                 "left = [ \"appLauncher\", \"SystemInfo\" ]\n"
                 "center = [ \"Workspaces\" ]\n"
                 "right = [ \"Tempo\", \"Settings\", \"Tray\" ]

"
                 "[[CustomModule]]\n"
                 "name = \"appLauncher\"\n"
                 "icon = \"\U0f15fc\"\n"
                 "type = \"Button\"\n"
                 "command = \"rofi -show drun\"\n\n"
                 "[workspaces]\n"
                 "visibility_mode = \"MonitorSpecific\"\n"
                 "enable_workspace_filling = true\n\n"
                 "[system_info]\n"
                 "indicators = [ \"Cpu\", \"Memory\", \"Temperature\" ]
"
                 "interval = 5\n\n"
                 "[system_info.cpu]\n"
                 "warn_threshold = 80\n"
                 "alert_threshold = 95\n\n"
                 "[system_info.memory]\n"
                 "warn_threshold = 50\n"
                 "alert_threshold = 75\n\n"
                 "[system_info.temperature]\n"
                 "units = \"Celsius\"\n"
                 "warn_threshold = 85\n"
                 "alert_threshold = 95\n\n"
                 "[tempo]\n"
                 "clock_format = \"%a %d %b %H:%M:%S\"\n\n"
                 "[media_player]\n"
                 "max_text_length = 100\n\n"
                 "[settings]\n"
                 "lock_cmd = \"loginctl lock-session\"\n"
                 "audio_sinks_more_cmd = \"pavucontrol -t 3\"
"
                 "audio_sources_more_cmd = \"pavucontrol -t 4\"
"
                 "wifi_more_cmd = \"nm-connection-editor\"\n"
                 "vpn_more_cmd = \"nm-connection-editor\"\n\n"
                 "[window_title]\n"
                 "truncate_title_after_length = 150\n\n"
                 "[appearance]\n"

                 "font_name = \"FiraCode Nerd Font\"\n"
                 "scale_factor = 1.25\n"
                 "opacity = 0.7\n"
                 "primary_color = \""
                 (hx "base10")
                 "\"\n"
                 "success_color = \""
                 (hx "base10")
                 "\"\n"
                 "warning_color = \""
                 (hx "base09")
                 "\"\n"
                 "danger_color = \""
                 (hx "base08")
                 "\"\n"
                 "text_color = \""
                 (hx "base07")
                 "\"\n"
                 "workspace_colors = [ \""
                 (hx "base11")
                 "\", \""
                 (hx "base11")
                 "\" ]\n"
                 "special_workspace_colors = [ \""
                 (hx "base11")
                 "\", \""
                 (hx "base11")
                 "\" ]\n\n"
                 "[appearance.bar]\n"
                 "surface = \"solid\"\n\n"
                 "[appearance.background_color]\n"
                 "base = \""
                 (hx "base00")
                 "88\"\n\n"
                 "[appearance.menu]\n"
                 "backdrop = 0.0\n"))

(define vscodium-theme-package-json
  (string-append "{\n"
                 "  \"name\": \"ubuntu-guix-theme\",\n"
                 "  \"displayName\": \"Ubuntu (Guix)\",\n"
                 "  \"version\": \"0.0.1\",\n"
                 "  \"publisher\": \"local\",\n"
                 "  \"engines\": { \"vscode\": \"^1.0.0\" },\n"
                 "  \"categories\": [ \"Themes\" ],\n"
                 "  \"contributes\": {\n"
                 "    \"themes\": [\n"
                 "      {\n"
                 "        \"label\": \"Ubuntu (Guix)\",\n"
                 "        \"uiTheme\": \"vs-dark\",\n"
                 "        \"path\": \"./themes/ubuntu-guix-color-theme.json\"
"
                 "      }\n"
                 "    ]\n"
                 "  }\n"
                 "}\n"))

(define vscodium-theme-json
  (string-append "{\n"
   "  \"name\": \"Ubuntu (Guix)\",\n"
   "  \"type\": \"dark\",\n"
   "  \"colors\": {\n"
   "    \"editor.background\": \""
   (hx "base00")
   "\",\n"
   "    \"editor.foreground\": \""
   (hx "base05")
   "\",\n"
   "    \"editorLineNumber.foreground\": \""
   (hx "base03")
   "\",\n"
   "    \"editorLineNumber.activeForeground\": \""
   (hx "base05")
   "\",\n"
   "    \"editorCursor.foreground\": \""
   (hx "base05")
   "\",\n"
   "    \"editor.selectionBackground\": \""
   (hx "base02")
   "\",\n"
   "    \"editor.lineHighlightBackground\": \""
   (hx "base01")
   "\",\n"
   "    \"editorIndentGuide.background1\": \""
   (hx "base02")
   "\",\n"
   "    \"activityBar.background\": \""
   (hx "base01")
   "\",\n"
   "    \"activityBar.foreground\": \""
   (hx "base05")
   "\",\n"
   "    \"sideBar.background\": \""
   (hx "base01")
   "\",\n"
   "    \"sideBar.foreground\": \""
   (hx "base05")
   "\",\n"
   "    \"statusBar.background\": \""
   (hx "base02")
   "\",\n"
   "    \"statusBar.foreground\": \""
   (hx "base05")
   "\",\n"
   "    \"titleBar.activeBackground\": \""
   (hx "base01")
   "\",\n"
   "    \"titleBar.activeForeground\": \""
   (hx "base05")
   "\",\n"
   "    \"tab.activeBackground\": \""
   (hx "base02")
   "\",\n"
   "    \"tab.inactiveBackground\": \""
   (hx "base01")
   "\",\n"
   "    \"tab.activeForeground\": \""
   (hx "base06")
   "\",\n"
   "    \"terminal.background\": \""
   (hx "base00")
   "\",\n"
   "    \"terminal.foreground\": \""
   (hx "base05")
   "\",\n"
   "    \"button.background\": \""
   (hx "base13")
   "\",\n"
   "    \"focusBorder\": \""
   (hx "base13")
   "\",\n"
   "    \"textLink.foreground\": \""
   (hx "base13")
   "\",\n"
   "    \"list.activeSelectionBackground\": \""
   (hx "base02")
   "\",\n"
   "    \"list.hoverBackground\": \""
   (hx "base01")
   "\"\n"
   "  },\n"
   "  \"tokenColors\": [\n"
   "    { \"scope\": \"comment\", \"settings\": { \"foreground\": \""
   (hx "base03")
   "\" } },\n"
   "    { \"scope\": \"string\", \"settings\": { \"foreground\": \""
   (hx "base11")
   "\" } },\n"
   "    { \"scope\": [\"constant.numeric\", \"constant.language\"],
"
   "      \"settings\": { \"foreground\": \""
   (hx "base09")
   "\" } },\n"
   "    { \"scope\": \"keyword\", \"settings\": { \"foreground\": \""
   (hx "base14")
   "\" } },\n"
   "    { \"scope\": [\"entity.name.function\", \"support.function\"],
"
   "      \"settings\": { \"foreground\": \""
   (hx "base13")
   "\" } },\n"
   "    { \"scope\": \"variable\", \"settings\": { \"foreground\": \""
   (hx "base08")
   "\" } },\n"
   "    { \"scope\": [\"entity.name.type\", \"entity.name.class\",
"
   "                 \"support.type\", \"support.class\"],
"
   "      \"settings\": { \"foreground\": \""
   (hx "base10")
   "\" } },\n"
   "    { \"scope\": \"entity.name.tag\", \"settings\": { \"foreground\": \""
   (hx "base08")
   "\" } }\n"
   "  ]\n"
   "}\n"))

(define vscodium-settings-json
  (string-append "{\n" "  \"workbench.colorTheme\": \"Ubuntu (Guix)\"
" "}\n"))
