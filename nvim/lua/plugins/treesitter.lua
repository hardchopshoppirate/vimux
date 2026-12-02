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

    -- Enable Treesitter highlighting and indentation natively
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        -- Start Treesitter highlighting for the buffer
        pcall(vim.treesitter.start, args.buf)
        
        -- Enable Treesitter indentation (disabled for ruby per your original config)
        if vim.bo[args.buf].filetype ~= 'ruby' then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
