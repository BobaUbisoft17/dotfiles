-- set dirs options
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_browse_split = 3 

vim.opt.encoding = "utf-8"
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.swapfile = false
vim.opt.scrolloff = 7
vim.opt.colorcolumn = "79"

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.clipboard:append("unnamedplus") 
vim.opt.fileformat = "unix"
vim.cmd("filetype indent on")

vim.keymap.set("i", "jk", "<esc>")

-- save changes without exit from file
vim.keymap.set("n", "<C-s>", ":w<CR>")
vim.keymap.set("i", "<C-s>", "<esc>:w<CR>gi")

-- save changes with exit from file
vim.keymap.set("n", "<C-x>", ":x<CR>")
vim.keymap.set("i", "<C-x>", "<esc>:x<CR>")

-- for copy text to global buffer
vim.keymap.set("v", "<C-c>", "\"+y")

-- line breaks
vim.keymap.set("n", "<D-Up>", ":m-2<CR>==")
vim.keymap.set("n", "<D-Down>", ":m+<CR>==")
vim.keymap.set("i", "<D-Up>", "<esc>:m-2<CR>==gi")
vim.keymap.set("i", "<D-Down>", "<esc>:m+<CR>==gi")

-- to find files by names and find code
vim.keymap.set({ "n", "i" }, ",f", "<cmd>Telescope find_files<CR>")
vim.keymap.set({ "n", "i" }, ",g", "<cmd>Telescope live_grep<CR>")

-- ctrl+z
vim.keymap.set("n", "<D-z>", "u")
vim.keymap.set("i", "<D-z>", "<C-o>u")

-- ctrl+y
vim.keymap.set("i", "<D-y>", "<C-o><C-r>")
vim.keymap.set("n", "<D-y>", "<C-r>")

-- set cursor on a few lines
vim.keymap.set("n", "<A-c>", "<C-q>")

-- walk between tabs
vim.keymap.set("n", "<C-Tab>", "gt")
vim.keymap.set("n", "<C-S-Tab>", "gT")
vim.keymap.set("i", "<C-Tab>", "<esc>gt")
vim.keymap.set("i", "<C-S-Tab>", "<esc>gT")

-- open terminal in new window
vim.keymap.set("n", "<leader>t", "<cmd>belowright 10split | terminal<cr>i")
-- back to normal mode
vim.keymap.set("t", "<esc>", "<C-\\><C-n>")
vim.keymap.set("t", "jk", "<esc>", { remap = true })
-- navigate between windows
vim.keymap.set("t", "<A-h>", "<C-\\><C-N><C-w>h")
vim.keymap.set("t", "<A-j>", "<C-\\><C-N><C-w>j")
vim.keymap.set("t", "<A-k>", "<C-\\><C-N><C-w>k")
vim.keymap.set("t", "<A-l>", "<C-\\><C-N><C-w>l")
vim.keymap.set("i", "<A-h>", "<C-\\><C-N><C-w>h")
vim.keymap.set("i", "<A-j>", "<C-\\><C-N><C-w>j")
vim.keymap.set("i", "<A-k>", "<C-\\><C-N><C-w>k")
vim.keymap.set("i", "<A-l>", "<C-\\><C-N><C-w>l")
vim.keymap.set("n", "<A-h>", "<C-w>h")
vim.keymap.set("n", "<A-j>", "<C-w>j")
vim.keymap.set("n", "<A-k>", "<C-w>k")
vim.keymap.set("n", "<A-l>", "<C-w>l")

-- refresh
vim.keymap.set("n", "<D-r>", "<cmd>so %<CR>")
vim.keymap.set("i", "<D-r>", "<esc><cmd>so %<CR>") 

-- set variable for simply use vim-plug
local Plug = vim.fn["plug#"]

-- call to install/use plugins
vim.call("plug#begin")

Plug('neovim/nvim-lspconfig')
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('saadparwaiz1/cmp_luasnip')
Plug('L3MON4D3/LuaSnip', { ['tag'] = 'v2.4.0', ['do'] = 'make install_jsregexp' })
Plug('ray-x/lsp_signature.nvim')

Plug('ellisonleao/gruvbox.nvim')
Plug('rose-pine/neovim')

-- telescope plugin
Plug('nvim-telescope/telescope-fzf-native.nvim', { ['do'] = 'make' })
Plug('nvim-lua/plenary.nvim')
Plug('nvim-telescope/telescope.nvim', { ['tag'] = '0.1.8' })
Plug('nvim-treesitter/nvim-treesitter', { ['do'] = ':TSUpdate'})

vim.call("plug#end")

vim.cmd.colorscheme("gruvbox")

vim.keymap.set("n", ",<space>", "<cmd>nohlsearch<CR>")

vim.opt.completeopt = "menuone,noselect"

local luasnip = require("luasnip")
local cmp = require("cmp")
cmp.setup {
    completiton = {
        autocomplete = false
    },
    snippet = {
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },
    mapping = {
        ['<C-p>'] = cmp.mapping.select_prev_item(),
        ['<C-n>'] = cmp.mapping.select_next_item(),
        ['<C-d>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.close(),
        ['<CR>'] = cmp.mapping.confirm {
        behavior = cmp.ConfirmBehavior.Replace,
        select = true,
        },
        ['<Tab>'] = function(fallback)
            if cmp.visible() then
                vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<C-n>", true, false, true), 'm')
            elseif luasnip.expand_or_jumpable() then
                vim.fn.feedkeys(vim.api.nvim_replace_termcodes('<Plug>luasnip-expand-or-jump', true, true, true), '')
            else
                fallback()
            end
        end,
        ['<S-Tab>'] = function(fallback)
            if cmp.visible() then
                vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<C-p>", true, false, true), 'm')
            elseif luasnip.jumpable(-1) then
                vim.fn.feedkeys(vim.api.nvim_replace_termcodes('<Plug>luasnip-jump-prev', true, true, true), '')
            else
                fallback()
            end
        end,
    },
    sources = {
        { name = 'nvim_lsp' },
        { name = 'luasnip' },
    },  
}

local on_attach = function(client, bufnr)

    -- Mappings.
    local opts = { noremap=true, silent=true }
        
    -- See `:help vim.lsp.*` for documentation on any of the below functions
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, opts)
    vim.keymap.set('n', '[d', vim.lsp.diagnostic.goto_prev, opts)
    vim.keymap.set('n', ']d', vim.lsp.diagnostic.goto_next, opts)
    vim.keymap.set('n', '<space>q', vim.lsp.diagnostic.set_loclist, opts)
    vim.keymap.set('n', '<space>f', function()
        vim.lsp.buf.format { async = true}
    end, opts)
    
    require("lsp_signature").on_attach({
      bind = true, -- This is mandatory, otherwise border config won't get registered.
      floating_window = true,
      floating_window_above_cur_line = true,
      floating_window_off_x = 20,
      doc_lines = 10,
      hint_prefix = '👻 '
    }, bufnr)  -- Note: add in lsp client on-attach
end

local servers = { 'pyright', 'gopls' }
for _, lsp in ipairs(servers) do
    vim.lsp.config(lsp, {
        on_attach = on_attach,
        flags = {
            debounce_text_changes = 150
        }
    })
end

require('telescope').load_extension('fzf')

