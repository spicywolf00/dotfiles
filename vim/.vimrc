set nocompatible

" load plugins
call plug#begin()

Plug 'nathangrigg/vim-beancount'
Plug 'altercation/vim-colors-solarized'

call plug#end()

set autochdir 			" cd to current file
set backup			" create backups
set backupdir=~/.cache/vim/backup//
set swapfile			" create swap files
set directory=~/.cache/vim/swap//
set undofile
set undodir=~/.cache/vim/undo//
set noexrc
set printoptions=number:y	" print linenumbers
set showmode			" print current mode
set wrapscan			" searches wrap around the end of file
set cursorline			" track position
set showmatch			" matching brackets & the like
set encoding=utf-8		" UTF-8 encoding for all new files
set ttyfast			" don't lag
set backspace=2			" full backspacing capabilities (indent,eol,start)
set wildmenu			" enhanced tab-completion
set wildmode=list:longest,full	" full completion options
set number			" show line numbers
set scrolloff=3			" keep 3 lines of context

set autoindent			" auto indents next new line
set expandtab			" insert spaces instead of tabs
set nojoinspaces		" No second space when joining lines that end in "."
set shiftwidth=4		" n cols for auto-indenting
set smartindent			" smart indents
set smarttab			" Respect space/tab settings
set tabstop=4			" tabs appear as n number of columns
set textwidth=80		" Limit comment lines to 80 characters
setlocal spell spelllang=en
set nospell			" disable spell checking by default

set hlsearch			" highlight all search results
set incsearch			" increment search
set ignorecase			" case-insensitive search
set smartcase			" uppercase causes case-sensitive search
set viminfo+=n~/.vim/viminfo	" viminfo location

" ftplugin
filetype plugin on
filetype indent on
syntax enable

" beancount
let beancount_root = '/home/spiho/finance/main.bean'

" colors
set background=dark
let g:solarized_termcolors=256
colorscheme solarized

" local settings
if filereadable(expand("~/.vim/vimrc.local"))
    source ~/.vim/vimrc.local
endif
