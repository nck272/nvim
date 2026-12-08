vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.clipboard = "unnamedplus"

opt.termguicolors = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true
opt.linebreak = false
opt.breakindent = false

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.winbar = "%f"
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.cmdheight = 0
opt.laststatus = 10
opt.winborder = "single"
opt.pumheight = 10
opt.pumblend = 10
opt.showmatch = true
opt.matchtime = 2
opt.title = true
opt.showcmd = true
opt.fillchars:append({ diff = "/" })

opt.ignorecase = true
opt.smartcase = true
opt.path:append("**")
opt.wildmode = "longest:full,full"
opt.wildmenu = true
opt.swapfile = false
opt.undofile = true
opt.undodir = vim.fn.expand("~/.cache/nvim/undodir")
opt.updatetime = 300
opt.timeoutlen = 500

opt.splitbelow = true
opt.splitright = true
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

require("vim._core.ui2").enable({
  msg = {
    target = "msg",
    targets = {
      emsg = "paper",
      echoerr = "paper",
      lua_error = "paper",
      rpc_error = "paper",
      list_cmd = "paper",
      verbose = "paper",
      shell_cmd = "paper",
      shell_err = "paper",
      shell_out = "paper",
      shell_ret = "paper",
      progress = "paper",
      search_cmd = "cmd",
      search_count = "cmd",
      completion = "cmd",
      wildlist = "cmd",
      confirm = "cmd",
      typed_cmd = "cmd",
    },
    msg = {
      height = 0.3,
      timeout = 5000,
    },
    paper = {
      height = 0.5,
    },
  },
})

opt.more = false
opt.inccommand = "split"
opt.shada = { "'10", "<0", "s10", "h" }
opt.formatoptions:remove("o")
opt.titlestring = '%t%( %M%)%( (%{expand("%:~:h")})%)%a (nvim)'
opt.completeopt = { "menu", "menuone", "noselect" }

vim.api.nvim_create_user_command("Unique", function()
  local start_line = vim.fn.getpos("'<")[2]
  local end_line = vim.fn.getpos("'>")[2]

  local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)

  local seen = {}
  local uniq = {}
  for _, l in ipairs(lines) do
    if not seen[l] then
      seen[l] = true
      table.insert(uniq, l)
    end
  end

  vim.api.nvim_buf_set_lines(0, start_line - 1, end_line, false, uniq)
end, { range = true })
