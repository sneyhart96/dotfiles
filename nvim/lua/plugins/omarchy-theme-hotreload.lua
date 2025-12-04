-- lua/plugins/omarchy-theme-hotreload.lua
return {
  {
    name = "theme-hotreload",
    dir = vim.fn.stdpath("config"),
    lazy = false,
    priority = 1000,
    config = function()
      local transparency_file = vim.fn.stdpath("config") .. "/plugin/after/transparency.lua"

      local function reload_theme()
        -- Unload the theme module to pick up changes
        package.loaded["plugins.theme"] = nil
        local ok, theme_spec = pcall(require, "plugins.theme")
        if not ok or not theme_spec then
          vim.notify("Failed to load plugins.theme", vim.log.levels.WARN)
          return
        end

        -- Apply the first theme in the spec
        for _, spec in ipairs(theme_spec) do
          if spec.opts and spec.opts.colorscheme then
            local colorscheme = spec.opts.colorscheme

            -- Set background first
            vim.o.background = "dark"

            -- Explicitly load the colorscheme plugin in lazy.nvim
            pcall(require("lazy").load, { plugins = { colorscheme } })

            -- Apply colorscheme after a short defer to ensure plugin is loaded
            vim.defer_fn(function()
              local ok2, _ = pcall(vim.cmd.colorscheme, colorscheme)
              if not ok2 then
                vim.notify("Failed to apply colorscheme: " .. colorscheme, vim.log.levels.ERROR)
                return
              end

              -- Reload transparency if available
              if vim.fn.filereadable(transparency_file) == 1 then
                vim.cmd.source(transparency_file)
              end
            end, 50) -- 50ms delay to allow lazy.nvim plugin initialization

            break
          end
        end
      end

      -- Reload theme on LazyReload
      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyReload",
        callback = reload_theme,
      })

      -- Apply theme on startup (deferred to ensure lazy.nvim finished loading plugins)
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          vim.schedule(reload_theme)
        end,
      })
    end,
  },
}
