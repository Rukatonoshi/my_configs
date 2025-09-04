require("config.lazy")
-- some remaps
vim.cmd("nnoremap qq :q<cr>")
vim.cmd("map <C-left> :tabp<cr>")
vim.cmd("map <C-right> :tabn<cr>")
--set colorscheme
--vim.cmd("colo zaibatsu")
vim.cmd("colorscheme evergarden")
-- trailing whitespaces are red
vim.cmd("hi ws ctermbg=Red guibg=Red")
vim.cmd("match ws /\\s\\+$/")
vim.cmd("hi ColorColumn ctermbg=Red guibg=Red")
-- color column to check long lines
vim.cmd("set cc=120")
-- tab = 4 spaces
vim.cmd("set tabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set expandtab")
-- ...who knows?
vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")
-- useful when searching patterns
vim.cmd("set showmatch")
vim.cmd("set hlsearch")
vim.cmd("set incsearch")
-- autointend?
vim.cmd("set ai")
-- wrap tells Vim to word wrap visually, without changing text
vim.cmd("set wrap")
-- only visualbells with potential urgency raise
vim.cmd("set visualbell")
vim.cmd("set t_vm=\\a")
-- show line numbers
vim.cmd("set number")
vim.cmd("set numberwidth=4")
-- some colors
vim.cmd("hi User1 ctermfg=250 ctermbg=237")
vim.cmd("hi User2 ctermfg=Yellow ctermbg=237")
vim.cmd("hi LineNr ctermfg=240 ctermbg=3 guifg=DarkMagenta")

-- line number highlight
vim.cmd("set cursorline")
vim.cmd("set cursorlineopt=number")
vim.cmd("hi CursorLine ctermfg=5 ctermbg=10 term=bold cterm=bold")
vim.cmd("hi CursorLineNr ctermfg=5 ctermbg=10 term=bold cterm=bold guifg=LightGreen")
vim.cmd("hi MatchParen ctermfg=LightMagenta guibg=DarkCyan")
vim.cmd("hi String ctermfg=167")
vim.cmd("hi Constant ctermfg=167")
vim.cmd("hi shVariable ctermfg=44")
vim.cmd("hi shDerefVar ctermfg=81")
vim.cmd("hi shDerefSimple ctermfg=81")
vim.cmd("hi shCmdSubRegion ctermfg=44")
vim.cmd("hi shSpecial ctermfg=Red")
vim.cmd("hi shCommandSub ctermfg=White")
vim.cmd("hi Pmenu ctermbg=Gray")
vim.cmd("hi PmenuSel ctermbg=White ctermfg=Black")
vim.cmd("hi Search term=bold ctermbg=3 ctermfg=9")
vim.cmd("nnoremap <F5> :let _s=@/<Bar>:%s/\\s\\+$//e<Bar>:%s/\\($\\n\\s*\\)\\+\\%$//<Bar>:let @/=_s<Bar><CR>")
