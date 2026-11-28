" SV imPROVED
set nocompatible

filetype on " Do detect filetype being worked on
set hlsearch

let mapleader = " "
let maplocalleader = "\\"

noremap <leader>f :find ./**/*

set number " Enables number
set relativenumber " Enables Relative number count

set lbr! " Enables word wrapping

set tabstop=2 " Sets tabstop to increment of 2
set shiftwidth=2 " Sets the tab to use spaces as its more stable
set expandtab " Increments by 2 when pressed

set mouse=a " Enables mouse support

if has('mouse_sgr')
    set ttymouse=sgr
else
    set ttymouse=xterm2
endif

" Enables deleting backspaces while using TMUX on Rocky Linux 10
set backspace=indent,eol,start

" Section for vim-plug
call plug#begin('~/.vim/plugged')

" List your plugins here
Plug 'tpope/vim-sensible'
Plug 'editorconfig/editorconfig-vim',
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'ojroques/vim-oscyank', {'branch': 'main'}

call plug#end()


vmap <leader>c <Plug>OSCYankVisual
nmap <leader>c <Plug>OSCYankOperator
nmap <leader>cc <leader>c_
nmap <leader>c <Plug>OSCYankVisual

" Tab-Shift Tab move through Coc's completion menu
inoremap <silent><expr> <TAB>
    \ coc#pum#visible() ? coc#pum#next(1) :
    \ CheckBackspace() ? "\<Tab>" :
    \ coc#refresh()
inoremap <silent><expr> <S-TAB>
    \ coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"


" Enter accept the highlighted suggestion: otherwise insert a newline
inoremap <silent><expr> <CR>
    \ coc#pum#visible() ? coc#pum#confirm() :
    \ "\<C-g>u<CR>\<c-r>=coc#on_enter()\<CR>"
function! CheckBackspace() abort
    return col('.') <= 1
        \ || strpart(getline('.'), col('.') - 2, 1) =~# '\s'
endfunction


" Set syntax highlighting
syntax enable
syn on


" Color schemes loaded after plug#end().
" Sets noterminal color
" Sets background option
set notermguicolors
set background=dark
