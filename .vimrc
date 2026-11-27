" Adapted from ~/.config/nvim (Neovim LazyVim)
" Using only: auto-pairs, vim-which-key, vim-gitgutter, treesitter

" ---- vim-plug (install with: curl -fLo ~/.vim/autoload/plug.vim --create-dirs
"   https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim)
call plug#begin('~/.vim/plugged')

" 1. mini-pairs equivalent
Plug 'jiangmiao/auto-pairs'

" 2. which-key
Plug 'liuchengxu/vim-which-key'

" 3. git-signs equivalent
Plug 'airblade/vim-gitgutter'

" 4. treesitter (approximation - treesitter is Neovim-only)
Plug 'sheerun/vim-polyglot'

" 5. LSP via coc.nvim
Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()

" ---- Colorscheme (ported from kanagawa)
set background=dark
colorscheme habamax

" ---- Options (ported from options.lua)
set colorcolumn=150
execute 'highlight ColorColumn ctermbg=red guibg=red'

" ---- Editor defaults
set number
set relativenumber
set expandtab
set tabstop=2
set shiftwidth=2
set smartindent
set hlsearch
set incsearch
set ignorecase
set smartcase
set scrolloff=8
set splitright
set splitbelow
set mouse=a
syntax on
filetype plugin indent on

" ---- Keymaps (ported from keymaps.lua)
let mapleader = " "
set timeoutlen=500

" Auto-center after movement
nnoremap <C-u> <C-u>zz
nnoremap <C-d> <C-d>zz
nnoremap n nzz
nnoremap N Nzz

" jk / Esc to clear search highlight
inoremap jk <Esc>:nohlsearch<CR>
nnoremap jk :nohlsearch<CR>
snoremap jk <Esc>:nohlsearch<CR>
nnoremap <Esc> :nohlsearch<CR>

" ---- which-key (ported from plugins/which-key.lua)
nnoremap <silent> <leader> :WhichKey ' '<CR>
vnoremap <silent> <leader> :WhichKeyVisual ' '<CR>


" ---- gitgutter
set updatetime=100

" ---- coc.nvim (LSP, ported from LazyVim lsp keymaps)
" Extensions to install on startup
let g:coc_global_extensions = [
  \ 'coc-json',
  \ 'coc-tsserver',
  \ 'coc-pyright',
  \ 'coc-rust-analyzer',
  \ 'coc-clangd',
  \ 'coc-go',
  \ 'coc-lua',
  \ 'coc-html',
  \ 'coc-css',
  \ 'coc-yaml',
  \ 'coc-toml',
  \ 'coc-sh',
  \ 'coc-markdownlint',
  \ 'coc-docker',
  \ 'coc-git',
  \ ]

" Use tab for trigger completion, navigation, and confirmation
inoremap <silent><expr> <TAB>
  \ coc#pum#visible() ? coc#pum#next(1) :
  \ CheckBackspace() ? "\<Tab>" :
  \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1] =~# '\s'
endfunction

" Use <CR> to confirm completion
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

" Use <C-j>/<C-k> to navigate pum
inoremap <silent><expr> <C-j> coc#pum#visible() ? coc#pum#next(1) : "\<C-j>"
inoremap <silent><expr> <C-k> coc#pum#visible() ? coc#pum#prev(1) : "\<C-k>"

" Use <C-space> to trigger completion
inoremap <silent><expr> <C-@> coc#refresh()

" Diagnostic navigation (ported from LazyVim [d ]d [e ]e [w ]w)
nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)
nmap <silent> [e <Plug>(coc-diagnostic-prev-error)
nmap <silent> ]e <Plug>(coc-diagnostic-next-error)
nmap <silent> [w <Plug>(coc-diagnostic-prev-warning)
nmap <silent> ]w <Plug>(coc-diagnostic-next-warning)

" GoTo code navigation (ported from LazyVim gd, gD, gI, gy, gr)
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gD <Plug>(coc-declaration)
nmap <silent> gI <Plug>(coc-implementation)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gr <Plug>(coc-references)

" Hover documentation (ported from LazyVim K)
nnoremap <silent> K :call CocActionAsync('doHover')<CR>

" Signature help (ported from LazyVim gK, <C-k>)
nnoremap <silent> gK :call CocActionAsync('showSignatureHelp')<CR>
inoremap <silent> <C-k> <C-o>:call CocActionAsync('showSignatureHelp')<CR>

" Code action (ported from LazyVim <leader>ca)
nmap <leader>ca <Plug>(coc-codeaction-cursor)
xmap <leader>ca <Plug>(coc-codeaction-selected)
nmap <leader>cA <Plug>(coc-codeaction-source)

" Rename (ported from LazyVim <leader>cr)
nmap <leader>cr <Plug>(coc-rename)

" Format (ported from LazyVim <leader>cf)
nmap <leader>cf <Plug>(coc-format)
xmap <leader>cf <Plug>(coc-format-selected)

" Diagnostics float (ported from LazyVim <leader>cd)
nnoremap <silent> <leader>cd :CocDiagnostics<CR>

" Organize imports (ported from LazyVim <leader>co)
nnoremap <silent> <leader>co :CocCommand editor.action.organizeImport<CR>

" CodeLens (ported from LazyVim <leader>cc, <leader>cC)
nnoremap <silent> <leader>cc :call CocActionAsync('codeLensAction')<CR>
nnoremap <silent> <leader>cC :call CocActionAsync('codeLensRefresh')<CR>

" Restart coc.nvim
nnoremap <silent> <leader>cR :CocRestart<CR>

" Open coc config
nnoremap <silent> <leader>cl :CocConfig<CR>

