local state = {
  win = -1,
  buf = {},
}

local function open_floating_terminal(command, buffer)
  buffer = buffer or 0

  -- Guard against nil before calling the API
  if not state.buf[buffer] or not vim.api.nvim_buf_is_valid(state.buf[buffer]) then
    state.buf[buffer] = vim.api.nvim_create_buf(false, true)
  end

  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  state.win = vim.api.nvim_open_win(state.buf[buffer], true, {
    relative = "editor",
    row = row,
    col = col,
    width = width,
    height = height,
    border = "rounded",
  })

  vim.fn.termopen(command, {
    on_exit = function(_, exit_code, _)
      if vim.api.nvim_win_is_valid(state.win) then
        vim.api.nvim_win_close(state.win, true)
      end
      if state.buf[buffer] and vim.api.nvim_buf_is_valid(state.buf[buffer]) then
        vim.api.nvim_buf_delete(state.buf[buffer], { force = true })
      end
      state.win = -1
      state.buf[buffer] = nil
    end,
  })
end

vim.api.nvim_create_user_command("FloatTerm", function(opts)
  local args = vim.split(vim.trim(opts.args), "%s+")
  local buffer = 0
  local cmd
  if #args >= 2 and tonumber(args[#args]) then
    buffer = tonumber(args[#args])
    cmd = table.concat(args, " ", 1, #args - 1)
  else
    cmd = opts.args ~= "" and opts.args or vim.o.shell
  end
  open_floating_terminal(cmd, buffer)
end, { nargs = "*" })

