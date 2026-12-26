if !has('nvim')
  set nocompatible
  set encoding=utf-8
endif
let mapleader = ","
inoremap jk <Esc>

if has('gui_macvim')
  set guifont=MesloLGS\ NF:h15
endif

set number showcmd nowrap
set hlsearch ignorecase smartcase incsearch
set nospell spelllang=en_us
augroup prose_spell
  autocmd!
  autocmd FileType * let &l:spell = index(['markdown', 'text', 'gitcommit'], &l:filetype) >= 0
augroup END
set tabstop=2 shiftwidth=2 expandtab
set backspace=indent,eol,start
set tags=tags

" Share swap files so Vim and Neovim can detect concurrent edits.
" A trailing // encodes the full file path to avoid basename collisions.
let s:state = expand('~/.local/state/vim')
let s:undo = has('nvim') ? 'undo-nvim' : 'undo-vim'
let s:root = escape(s:state, ' ,')
let &directory = s:root . '/swap//'
let &backupdir = s:root . '/backup//'
let &undodir = s:root . '/' . s:undo . '//'
for s:dir in ['swap', 'backup', s:undo]
  call mkdir(s:state . '/' . s:dir, 'p', 0700)
endfor
set swapfile nobackup writebackup undofile

if has('nvim-0.10') && !empty($SSH_CONNECTION)
  " Copy explicitly to the SSH client's clipboard. Keep normal yanks local.
  let g:clipboard = 'osc52'
  set clipboard=
  nnoremap <leader>y "+yy
  xnoremap <leader>y "+y
elseif has('clipboard')
  set clipboard=unnamed
endif

nnoremap <leader>f 1z=
nnoremap <leader>s :setlocal spell!<CR>
xnoremap . :normal! .<CR>
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
nnoremap <CR> :nohlsearch<CR>

if !empty(globpath(&runtimepath, 'autoload/plug.vim'))
  call plug#begin()
  Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
  Plug 'junegunn/fzf.vim'
  Plug 'tpope/vim-surround'
  Plug 'preservim/nerdtree'
  Plug 'dense-analysis/ale'
  Plug 'vim-airline/vim-airline'
  Plug 'tpope/vim-commentary'
  Plug 'tpope/vim-fugitive'
  Plug 'tpope/vim-rails'
  Plug 'easymotion/vim-easymotion'
  Plug 'ntpeters/vim-better-whitespace'
  Plug 'vim-ruby/vim-ruby'
  Plug 'NLKNguyen/papercolor-theme'
  call plug#end()

  nnoremap <leader>t :Files<CR>
  nnoremap <leader>r :Rg<CR>
else
  filetype plugin indent on
  syntax enable
endif

set background=dark
if !empty(globpath(&runtimepath, 'colors/PaperColor.vim'))
  colorscheme PaperColor
endif

" Neovim can detect true color after PaperColor has selected its palette.
if has('nvim')
  augroup papercolor_terminal
    autocmd!
    autocmd OptionSet termguicolors if get(g:, 'colors_name', '') ==# 'PaperColor' | colorscheme PaperColor | endif
  augroup END
endif
