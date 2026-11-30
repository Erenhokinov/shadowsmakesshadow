(define-module (stylix yazi)
  
  #:export (yazi-toml keymap-toml theme-toml init-lua))

(define yazi-toml
  (string-append "[plugin]\n"
                 "[[plugin.prepend_fetchers]]\n"
                 "url   = \"*\"\n"
                 "run   = \"git\"\n"
                 "group = \"git\"\n\n"
                 "[[plugin.prepend_fetchers]]\n"
                 "url   = \"*/\"\n"
                 "run   = \"git\"\n"
                 "group = \"git\"\n"))

(define keymap-toml
  (string-append "[mgr]\n"
   "prepend_keymap = [\n"
   "  { on = [ \"g\", \"p\" ], run = \"cd ~/Projects\",    desc = \"Go to projects\" },
"
   "  { on = [ \"g\", \"s\" ], run = \"cd ~/Screenshots\", desc = \"Go to screenshots\" },
"
   "  { on = [ \"@\" ],       run = \"shell ' \\\"$@\\\"' --cursor=0 --interactive\", desc = \"Open shell\" },
"
   "  { on = [ \"<C-h>\" ],   run = \"hidden toggle\", desc = \"Toggle hidden files\" },
"
   "  { on = [ \"y\", \"y\" ], run = \"yank\",           desc = \"Yank (copy) files\" },
"
   "  { on = [ \"y\", \"p\" ], run = \"copy path\",      desc = \"Copy file path\" },
"
   "  { on = [ \"y\", \"d\" ], run = \"copy dirname\",   desc = \"Copy directory name\" },
"
   "  { on = [ \"y\", \"n\" ], run = \"copy filename\",  desc = \"Copy filename\" },
"
   "  { on = [ \"y\", \"N\" ], run = \"copy name_without_ext\", desc = \"Copy name without extension\" },
"
   "  { on = [ \"d\", \"d\" ], run = \"yank --cut\",     desc = \"Cut files\" },
"
   "  { on = [ \"d\", \"D\" ], run = \"remove --force\", desc = \"Delete permanently\" },
"
   "  { on = [ \"p\", \"p\" ], run = \"paste\",          desc = \"Paste files\" },
"
   "  { on = [ \"p\", \"P\" ], run = \"paste --force\",  desc = \"Paste (overwrite)\" },
"
   "  { on = [ \"c\", \"d\" ], run = \"cd --interactive\", desc = \"Interactive cd\" },
"
   "  { on = [ \"o\", \"m\" ], run = \"sort mtime --reverse=no\",       desc = \"Sort by mtime\" },
"
   "  { on = [ \"o\", \"M\" ], run = \"sort mtime --reverse=yes\",      desc = \"Sort by mtime (reverse)\" },
"
   "  { on = [ \"o\", \"b\" ], run = \"sort natural --reverse=no\",     desc = \"Sort naturally\" },
"
   "  { on = [ \"o\", \"B\" ], run = \"sort natural --reverse=yes\",    desc = \"Sort naturally (reverse)\" },
"
   "  { on = [ \"o\", \"a\" ], run = \"sort alphabetical --reverse=no\", desc = \"Sort alphabetically\" },
"
   "  { on = [ \"o\", \"A\" ], run = \"sort alphabetical --reverse=yes\", desc = \"Sort alphabetically (reverse)\" },
"
   "  { on = [ \"o\", \"e\" ], run = \"sort extension --reverse=no\",    desc = \"Sort by extension\" },
"
   "  { on = [ \"o\", \"E\" ], run = \"sort extension --reverse=yes\",   desc = \"Sort by extension (reverse)\" },
"
   "  { on = [ \"o\", \"s\" ], run = \"sort size --reverse=no\",         desc = \"Sort by size\" },
"
   "  { on = [ \"o\", \"S\" ], run = \"sort size --reverse=yes\",        desc = \"Sort by size (reverse)\" },
"
   "  { on = [ \"t\" ],       run = \"tab_create --current\", desc = \"New tab\" },
"
   "  { on = [ \"x\" ],       run = \"close\",            desc = \"Close tab\" },
"
   "  { on = [ \"J\" ],       run = \"tab_switch 1 --relative\",  desc = \"Next tab\" },
"
   "  { on = [ \"<C-Tab>\" ], run = \"tab_switch 1 --relative\",  desc = \"Next tab\" },
"
   "  { on = [ \"K\" ],       run = \"tab_switch -1 --relative\", desc = \"Previous tab\" },
"
   "  { on = [ \"<C-BackTab>\" ], run = \"tab_switch -1 --relative\", desc = \"Previous tab\" },
"
   "  { on = [ \"u\" ],       run = \"undo\",             desc = \"Undo\" },
"
   "  { on = [ \"<C-r>\" ],   run = \"redo\",             desc = \"Redo\" },
"
   "]\n"))

(define theme-toml
  (string-append "[icon]\n"
                 "dirs = [\n"
                 "  { name = \".config\",        text = \"\" },
"
                 "  { name = \".git\",           text = \"\" },
"
                 "  { name = \".github\",        text = \"\" },
"
                 "  { name = \".npm\",           text = \"\" },
"
                 "  { name = \"Desktop\",        text = \"\" },
"
                 "  { name = \"Development\",    text = \"\" },
"
                 "  { name = \"Documents\",      text = \"\" },
"
                 "  { name = \"Downloads\",      text = \"\" },
"
                 "  { name = \"Library\",        text = \"\" },
"
                 "  { name = \"Movies\",         text = \"\" },
"
                 "  { name = \"Music\",          text = \"\" },
"
                 "  { name = \"Pictures\",       text = \"\" },
"
                 "  { name = \"Public\",         text = \"\" },
"
                 "  { name = \"Videos\",         text = \"\" },
"
                 "  { name = \"nixos\",          text = \"\" },
"
                 "  { name = \"Archive\",        text = \"\" },
"
                 "  { name = \"Media\",          text = \"\" },
"
                 "  { name = \"Podcasts\",       text = \"\" },
"
                 "  { name = \"Drive\",          text = \"\" },
"
                 "  { name = \"KP\",             text = \"\" },
"
                 "  { name = \"Books\",          text = \"\" },
"
                 "  { name = \"Games\",          text = \"\" },
"
                 "  { name = \"Game Saves\",     text = \"\" },
"
                 "  { name = \"Templates\",      text = \"\" },
"
                 "  { name = \"Notes\",          text = \"\" },
"
                 "  { name = \"Projects\",       text = \"\" },
"
                 "  { name = \"Screenshots\",    text = \"\" },
"
                 "]\n"))

(define init-lua
  (string-append "require(\"git\"):setup()\n\n"
   "require(\"yatline\"):setup({\n"
   "  section_separator = { open = \"\", close = \"\" },
"
   "  part_separator = { open = \"\", close = \"\" },
"
   "  inverse_separator = { open = \"\", close = \"\" },
"
   "\n"
   "  style_a = {\n"
   "    fg = \"black\",\n"
   "    bg_mode = {\n"
   "      normal = \"white\",\n"
   "      select = \"brightyellow\",\n"
   "      un_set = \"brightred\"\n"
   "    }\n"
   "  },\n"
   "  style_b = { bg = \"brightblack\", fg = \"brightwhite\" },
"
   "  style_c = { bg = \"black\", fg = \"brightwhite\" },
"
   "\n"
   "  permissions_t_fg = \"green\",\n"
   "  permissions_r_fg = \"yellow\",\n"
   "  permissions_w_fg = \"red\",\n"
   "  permissions_x_fg = \"cyan\",\n"
   "  permissions_s_fg = \"white\",\n"
   "\n"
   "  tab_width = 20,\n"
   "  tab_use_inverse = false,\n"
   "\n"
   "  selected = { icon = \"󰻭\", fg = \"yellow\" },
"
   "  copied = { icon = \"\", fg = \"green\" },
"
   "  cut = { icon = \"\uf0c4\", fg = \"red\" },\n"
   "\n"
   "  total = { icon = \"󰮍\", fg = \"yellow\" },
"
   "  succ = { icon = \"\uf05d\", fg = \"green\" },\n"
   "  fail = { icon = \"\uf05c\", fg = \"red\" },\n"
   "  found = { icon = \"\U0f0b95\", fg = \"blue\" },\n"
   "  processed = { icon = \"󰐍\", fg = \"green\" },
"
   "\n"
   "  show_background = true,\n"
   "\n"
   "  display_header_line = true,\n"
   "  display_status_line = true,\n"
   "\n"
   "  component_positions = { \"header\", \"tab\", \"status\" },
"
   "\n"
   "  header_line = {\n"
   "    left = {\n"
   "      section_a = {\n"
   "        { type = \"line\", custom = false, name = \"tabs\", params = {\"left\"} },
"
   "      },\n"
   "      section_b = {},\n"
   "      section_c = {},\n"
   "    },\n"
   "    right = {\n"
   "      section_a = {},\n"
   "      section_b = {},\n"
   "      section_c = {},\n"
   "    },\n"
   "  },\n"
   "\n"
   "  status_line = {\n"
   "    left = {\n"
   "      section_a = {\n"
   "        { type = \"string\", custom = false, name = \"tab_mode\" },
"
   "      },\n"
   "      section_b = {\n"
   "        { type = \"string\", custom = false, name = \"hovered_size\" },
"
   "      },\n"
   "      section_c = {\n"
   "        { type = \"string\", custom = false, name = \"hovered_path\" },
"
   "        { type = \"coloreds\", custom = false, name = \"count\" },
"
   "      },\n"
   "    },\n"
   "    right = {\n"
   "      section_a = {\n"
   "        { type = \"string\", custom = false, name = \"cursor_position\" },
"
   "      },\n"
   "      section_b = {\n"
   "        { type = \"string\", custom = false, name = \"cursor_percentage\" },
"
   "      },\n"
   "      section_c = {\n"
   "        { type = \"string\", custom = false, name = \"hovered_file_extension\", params = { true } },
"
   "        { type = \"coloreds\", custom = false, name = \"permissions\" },
"
   "      },\n"
   "    },\n"
   "  },\n"
   "})\n"))
