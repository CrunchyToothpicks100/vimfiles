call plug#begin()

" Make sure to run :PlugInstall
" Linux: Move ~/vimfiles to ~/.vim
" Windows: Change ~/.vim/ to ~/vimfiles/ in this file 

" Some colorschemes
Plug 'sainnhe/everforest' " forest green-blue bg, red and many shades of green
Plug 'arcticicestudio/nord-vim' " Cobalt blue bg, ice blue, light green
Plug 'joshdick/onedark.vim' " Gray bg, pink, lightgreen, orange

" Allows fuzzy find files
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

Plug 'christoomey/vim-tmux-navigator'

" Type pairs of things
Plug 'jiangmiao/auto-pairs'

" Vim-airline (lightweight powerline)
Plug 'vim-airline/vim-airline'

call plug#end()

" Send tmux-256colors to tmux
if &term =~# '^\%(screen\|tmux\)'
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
endif

" ---- Set Shell for Windows ----
if has('win32') || has('win64')
  set shell=cmd.exe
  set shellcmdflag=/c
  set shellquote=
  set shellxquote=\"
endif

" ---- Statusline ----
source ~/vimfiles/airline.vim

set termguicolors
set background=dark

" ---- Basics ----
set nocompatible
set cursorline
set relativenumber
set hidden

" ---- Indentation (C++) ----
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set expandtab

" ---- Search ----
set ignorecase
set smartcase
set incsearch
set nohlsearch

" ---- Editing comfort ----
set backspace=indent,eol,start
set wrap
set linebreak

" ---- Quality of life ----
set clipboard=unnamedplus
set pastetoggle=<F2>
set undofile
set undodir=~/vimfiles/undofiles/

" ---- Style ----
syntax on
filetype plugin indent on

" ---- Mapping ----
let mapleader = " "

" ---- Normal Mode ----

" Visual block, save and close, reload (discard unsaved edits)
nnoremap <leader>v <C-v>
nnoremap <leader>z ZZ
nnoremap <leader>r <Cmd>edit!<CR>

" Navigate tabs
nnoremap <A-[> gT
nnoremap <A-]> gt

" Wrap at the next space after column 71, or add a blank line
nnoremap <leader>w 070lf<Space>xi<CR><Esc>
nnoremap <leader>oj o<Esc>
nnoremap <leader>ok O<Esc>

" Split HTML tags and remove the first or last space
nnoremap <leader>hs _f>a<CR><Esc>$F<lt>i<CR><Esc>k
nnoremap <leader>x _f<Space>x
nnoremap <leader>X $F<Space>x

" Source the current Vim script and toggle the background
nmap <A-s> <Cmd>source %<CR>
nnoremap <leader>tl <Cmd>let &background = &background ==# 'dark' ? 'light' : 'dark'<CR>

" Navigate buffer
nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprev<CR>

" Requires netrw (built-in) or NERDTree plugin
nnoremap <leader>e :Ex<CR>

" Fuzzy file finder, Requires fzf.vim plugin
nnoremap <leader>s :Files<CR>

" Toggle terminal
nnoremap <A-i> :terminal<CR>

" Open vimrc
nnoremap <leader>, :e $MYVIMRC<CR>

" Seamless navigation between Vim splits and tmux panes
let g:tmux_navigator_no_mappings = 1

" Terminal Alt keys arrive as Escape followed by the letter.
if !has('gui_running') && !has('nvim')
    set ttimeout ttimeoutlen=50
    for s:key in ['h', 'j', 'k', 'l']
        execute "set <A-" . s:key . ">=\e" . s:key
    endfor
    unlet s:key
endif

nnoremap <A-h> <Cmd>TmuxNavigateLeft<CR>
nnoremap <A-j> <Cmd>TmuxNavigateDown<CR>
nnoremap <A-k> <Cmd>TmuxNavigateUp<CR>
nnoremap <A-l> <Cmd>TmuxNavigateRight<CR>

" Function to toggle netrw in a vertical split
function! ToggleNetrw()
  let i = bufnr("$")
  while i >= 1
    if getbufvar(i, "&filetype") == "netrw"
      if bufwinnr(i) != -1
        execute bufwinnr(i) . "wincmd w"
        close
        return
      endif
    endif
    let i -= 1
  endwhile
  execute "vs ."
endfunction

nnoremap <silent> \ :call ToggleNetrw()<CR>

" ---- Insert Mode ----

" Escape
inoremap jk <Esc>

" ---- Terminal Mode ----
if has('terminal')
    tnoremap jk <C-W>N
endif

silent! colorscheme everforest
