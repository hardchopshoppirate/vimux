-- Keymaps for copying file paths
local function copy_file_path(format)
  local current_file = vim.fn.expand('%:p') -- Get absolute path
  local home = os.getenv('HOME')
  local project_root = vim.fn.getcwd() -- Get current working directory (project root)
  
  local path_to_copy = current_file
  
  if format == 'relative' then
    -- Path relative to project root
    path_to_copy = vim.fn.fnamemodify(current_file, ':~:.')
  elseif format == 'from_src' then
    -- Path relative to src directory (if exists)
    local src_path = project_root .. '/src'
    if vim.fn.isdirectory(src_path) == 1 then
      path_to_copy = current_file:gsub(vim.pesc(src_path) .. '/', '')
    else
      path_to_copy = vim.fn.fnamemodify(current_file, ':~:.')
    end
  elseif format == 'from_home' then
    -- Path relative to home directory
    path_to_copy = current_file:gsub(vim.pesc(home) .. '/', '~/')
  elseif format == 'absolute' then
    -- Absolute path (default)
    path_to_copy = current_file
  end
  
  -- Copy to clipboard
  vim.fn.setreg('+', path_to_copy)
  vim.notify('Copied path: ' .. path_to_copy, vim.log.levels.INFO)
end

-- Set keymaps
vim.keymap.set('n', '<leader>cp', function() copy_file_path('relative') end, { desc = '[C]opy [P]ath (relative to project)' })
vim.keymap.set('n', '<leader>cs', function() copy_file_path('from_src') end, { desc = '[C]opy [S]rc path' })
vim.keymap.set('n', '<leader>ch', function() copy_file_path('from_home') end, { desc = '[C]opy [H]ome path' })
vim.keymap.set('n', '<leader>ca', function() copy_file_path('absolute') end, { desc = '[C]opy [A]bsolute path' })