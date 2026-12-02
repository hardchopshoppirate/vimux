-- Highlight, edit, and navigate code using modern treesitter APIs
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  build = ':TSUpdate',
  event = { 'BufReadPost', 'BufNewFile' },
  config = function()
    local ts = require('nvim-treesitter')
    ts.setup()

    -- Ensure required parsers are installed
    local parsers = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
    
    -- Check what is currently installed and install missing ones asynchronously
    local installed = require('nvim-treesitter.config').get_installed()
    local to_install = {}
    for _, p in ipairs(parsers) do
      if not vim.tbl_contains(installed, p) then
        table.insert(to_install, p)
      end
    end
    
    if #to_install > 0 then
      vim.defer_fn(function()
        ts.install(to_install)
      end, 0)
    end

    ---@param buf integer
    ---@param language string
    local function try_attach(buf, language)
      -- The buffer may be gone by the time we get here (e.g. after an async install)
      if not vim.api.nvim_buf_is_valid(buf) then return end
      -- Make sure a parser exists and is loaded
      if not vim.treesitter.language.add(language) then return end

      -- Highlighting
      if not pcall(vim.treesitter.start, buf, language) then return end

      -- Indentation: only when the language ships an indent query
      -- (disabled for ruby per original config)
      if language ~= 'ruby' and vim.treesitter.query.get(language, 'indents') ~= nil then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        local language = vim.treesitter.language.get_lang(args.match)
        if language then try_attach(args.buf, language) end
      end,
    })
  end,
}
