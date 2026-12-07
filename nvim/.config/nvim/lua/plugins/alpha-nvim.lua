-- Customizes the alpha start screen. Alpha itself is enabled by the
-- `lazyvim.plugins.extras.ui.alpha` extra in lazyvim.json (it must load as an
-- extra so it runs before other extras that extend the dashboard, e.g. the
-- snacks picker). To go back to the snacks dashboard, remove the extra via
-- `:LazyExtras` or delete its line from lazyvim.json.
return {
  {
    "goolord/alpha-nvim",
    optional = true,
    opts = function(_, dashboard)
      -- Drop an ASCII-art file here to replace the default header.
      local header_file = vim.fs.normalize("~/.config/nvim/lua/rc/files/dashboard_custom_header.txt")
      if vim.uv.fs_stat(header_file) then
        local lines = vim.fn.readfile(header_file)
        -- Strip blank lines (spaces or braille blanks) from top and bottom so
        -- the art sits as high as possible.
        local function is_blank(l)
          return l:gsub("⠀", ""):match("^%s*$") ~= nil
        end
        while lines[1] and is_blank(lines[1]) do
          table.remove(lines, 1)
        end
        while lines[#lines] and is_blank(lines[#lines]) do
          table.remove(lines)
        end
        dashboard.section.header.val = lines
      else
        dashboard.section.header.val = {
          [[ ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗]],
          [[ ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║]],
          [[ ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║]],
          [[ ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
          [[ ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║]],
          [[ ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        }
      end
      -- Dashboard colors: tweak the hex values here. Re-applied on colorscheme
      -- changes because :colorscheme clears custom highlight groups.
      local function set_dashboard_hl()
        vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#ffffff" })
        vim.api.nvim_set_hl(0, "AlphaShortcut", { fg = "#ffffff", bold = true })
        vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#858585" })
      end
      set_dashboard_hl()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = set_dashboard_hl })
      dashboard.section.header.opts.hl = "AlphaHeader"
      -- Drop the footer (the ui.alpha extra fills it with plugin load stats
      -- after startup; removing it from the layout keeps it off screen).
      for i, section in ipairs(dashboard.opts.layout) do
        if section == dashboard.section.footer then
          table.remove(dashboard.opts.layout, i)
          break
        end
      end
      -- The ui.alpha extra sets the top padding to 8; the tall header needs
      -- every row it can get, so remove it and tighten the header/buttons gap.
      dashboard.opts.layout[1].val = 0
      dashboard.opts.layout[3].val = 1
      dashboard.section.buttons.val = {
        dashboard.button("s", " open last session", [[:lua require("persistence").load()<CR>]]),
        dashboard.button("r", " recently opened files", ":lua Snacks.picker.recent()<CR>"),
        dashboard.button("f", " find file", ":lua Snacks.picker.files()<CR>"),
        dashboard.button("n", " new file", ":enew<CR>"),
        dashboard.button("b", " bookmarks", ":lua Snacks.picker.marks()<CR>"),
        -- Memo buttons need renerocksai/telekasten.nvim (not currently installed).
        -- dashboard.button("n", " Memo New", ":Telekasten new_note<CR>"),
        -- dashboard.button("t", " Memo Today", ":Telekasten goto_today<CR>"),
        -- dashboard.button("w", " Memo Week", ":Telekasten goto_thisweek<CR>"),
        -- dashboard.button("m", " Memo List", ":Telekasten find_notes<CR>"),
        dashboard.button("p", " update plugins", ":Lazy sync<CR>"),
        dashboard.button("q", " quit", ":qa<CR>"),
      }
      for _, btn in ipairs(dashboard.section.buttons.val) do
        btn.opts.hl = "AlphaButtons"
        btn.opts.hl_shortcut = "AlphaShortcut"
      end
    end,
  },
}
