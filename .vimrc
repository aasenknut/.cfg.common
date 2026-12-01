set guicursor=n-v-c:block-Cursor " Block cursor.
set shell=/opt/homebrew/bin/zsh " If this is not set correctly stuff will fail, e.g., fzf and ripgrep.
set mouse=a " Enable mouse
set hlsearch
set hidden
set rnu " Relative line numbers
set nu " Line numbers
set incsearch
set noerrorbells
set tabstop=4 softtabstop=4
set foldmethod=manual
set shiftwidth=4
set expandtab
set smartindent
set smartcase
set ignorecase
set autoindent
set nowrap
set noswapfile
set nobackup
set undodir=~/.vim/undodir
set undofile
set nowritebackup
set cmdheight=2 " Better display messages
set noshowcmd " Don't display, e.g., key strokes
set updatetime=300 " better experience for diagnostic messages
set shortmess+=c " don't give |ins-completion-menu| messages.
set signcolumn=yes
set formatoptions-=cro " Stop newline continution of comments
set clipboard^=unnamed,unnamedplus " Cross platform solution for clipboard.
set colorcolumn=80
set list
set listchars=tab:»\ ,trail:·,eol:¬
set nrformats+=alpha " To increment letters in addition to numbers
set completeopt=menu,menuone,noinsert,noselect " For autocomplete. See :help completeopt
language en_US
syntax on
"  Colours
let base16colorspace=256

" set leader
let mapleader = "\<Space>"

"------------------------------------------------------------------------------
" Auto update files on change
"------------------------------------------------------------------------------
set autoread
au CursorHold * checktime

" -------
" WINDOWS
" -------
" bind Ctrl+<movement> keys to move around the windows
nnoremap <c-j> <c-w>j
nnoremap <c-k> <c-w>k
nnoremap <c-l> <c-w>l
nnoremap <c-h> <c-w>h
" Window resize
" Height:
nnoremap <silent> <Leader>+ :exe "resize " . (winheight(0) * 3/2)<CR>
nnoremap <silent> <Leader>- :exe "resize " . (winheight(0) * 2/3)<CR>
" ----
" TABS
" ----
" move around between tabs:
nnoremap <leader>1 1gt
nnoremap <leader>2 2gt
nnoremap <leader>3 3gt
nnoremap <leader>4 4gt
nnoremap <leader>5 5gt
nnoremap <leader>6 5gt
nnoremap <leader>7 5gt
nnoremap <leader>8 5gt
nnoremap <leader>9 5gt
" open and close:
nnoremap <leader>to :tabnew%<CR>
nnoremap <leader>tc :tabclose<CR>

" Move lines up and down
vnoremap <c-j> :m '>+1<CR>gv=gv
vnoremap <c-k> :m '<-2<CR>gv=gv

" write file
nnoremap <leader>w :w<cr>

" quit file
nnoremap <leader>q :q!<cr>

" Use CTRL-L instead of <Esc> for relevant modes
inoremap <c-l> <esc>
xnoremap <c-l> <esc>
tnoremap <c-l> <C-\><C-n>

" Jumplist fix. Since <Tab> is going to be used for indentation, we need to remap <C-i>
nnoremap <C-n> <C-i>

" Fix indentaion mapping
nnoremap <Tab> >>_
vnoremap <Tab> >
nnoremap <S-Tab> <<
vnoremap <S-Tab> <<
inoremap <S-Tab> <C-d>

" Register mapping
vnoremap <leader>pp "_dP

" Center
nnoremap <C-d> <C-d>zz
nnoremap <C-u>, <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

 
" -------------
" QUICKFIX LIST
" -------------
" Clear quickfix list:
nmap <leader>cl :cexpr []<cr>
" Populate quickfix list with buffers:
command! Qbuffers call setqflist(map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), '{"bufnr":v:val}'))
nmap <leader>cb :Qbuffers<cr>
