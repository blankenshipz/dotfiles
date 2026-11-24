" " Install plugins
" call plug#begin('~/.vim/plugged')
" Plug 'arcticicestudio/nord-vim'
" Plug 'bazelbuild/vim-ft-bzl'
" Plug 'elmcast/elm-vim'
" " Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' } " Jury Service 
" Plug 'hashicorp/sentinel.vim'
" Plug 'hashivim/vim-terraform'
" Plug 'kien/ctrlp.vim'
" Plug 'kristijanhusak/vim-hybrid-material'
" Plug 'rust-lang/rust.vim'
" Plug 'sbdchd/vim-hybrid'
" Plug 'scrooloose/nerdtree'
" Plug 'tpope/vim-commentary'
" Plug 'tpope/vim-fugitive'
" Plug 'tpope/vim-rhubarb'
" Plug 'tpope/vim-surround'
" Plug 'tpope/vim-abolish'
" Plug 'vimwiki/vimwiki'
" Plug 'neoclide/coc.nvim', {'tag': '*', 'branch': 'release'}
" Plug 'elixir-editors/vim-elixir'
" Plug 'puremourning/vimspector'
"
" Plug 'williamboman/mason.nvim'
" Plug 'williamboman/mason-lspconfig.nvim'
" Plug 'neovim/nvim-lspconfig'    " Collection of configurations for built-in LSP client
"
" Plug 'hrsh7th/nvim-cmp'         " Autocompletion plugin
" Plug 'hrsh7th/cmp-nvim-lsp'     " LSP source for nvim-cmp
"
" Plug 'hrsh7th/cmp-vsnip'
" Plug 'hrsh7th/vim-vsnip'
"
" Plug 'hrsh7th/cmp-buffer'
" Plug 'hrsh7th/cmp-path'
" Plug 'hrsh7th/cmp-cmdline'
" call plug#end()
"
" " Show Syntax Highlighting
" syntax on
"
" " We're running VIM, not VI!
" set nocompatible
"
" " Wrap gitcommit file types at the appropriate length
" filetype indent plugin on
"
" " Show Trailing Whitespace
" set list listchars=tab:▸\ ,trail:.
"
" " Highlight Found Text
" set hlsearch
"
" " Tabs are two spaces
" set tabstop=2
"
" " A shift << >> is two spaces
" set shiftwidth=2
"
" " A tab in insert mode is two spaces
" set expandtab
"
" " Show Line Numbers
" set number
"
" " Complete settings
" set wildmenu
"
" " Use System Clipboard; handy
" set clipboard=unnamed
"
" " Splits occur to the right or down
" set splitright
" set splitbelow
"
" " Various Mappings
"
" " Lets Learn to Navigate - Arrow Keys Map to NOOPS
" noremap <Up> <NOP>
" noremap <Down> <NOP>
" noremap <Left> <NOP>
" noremap <Right> <NOP>
"
" " Lets Navigate Windows with Standard Movements
" nmap <C-J> <C-W><C-J>
" nmap <C-K> <C-W><C-K>
" nmap <C-H> <C-W><C-H>
" nmap <C-L> <C-W><C-L>
"
" " Backup to ~/.vim/backup with full file names
" set backup
" set backupdir=~/.vim/backup//
"
" " Keep undo history across sessions
" set undodir=~/.vim/undo
" set undofile
"
" " Disable swap files
" set updatecount=0
"
" " Set our Colorscheme
" set background=dark
" colorscheme hybrid
"
" " show a marker at 80th character
" set colorcolumn=80
"
" " Keep our window history when going to the background
" set t_ti= t_te=
"
" " Disable Ex Mode
" map Q <Nop>
"
" " Spellcheck md files
" autocmd BufRead,BufNewFile *.md setlocal spell
"
" " Spellcheck commits
" autocmd FileType gitcommit setlocal spell
"
" " Word complete
" set complete+=kspell
"
" " Setup vimwiki
" let g:vimwiki_list = [{'path': '~/Dropbox/vimwiki/', 'syntax': 'markdown', 'ext': '.md'}]
"
" " Special templates for meetings
" if has("autocmd")
"   augroup templates
"     autocmd BufNewFile **/meetings/*.md 0r ~/.vim/templates/meeting.md
"     autocmd BufNewFile **/reviews/*self*.md 0r ~/.vim/templates/self-assessment.md
"     autocmd BufNewFile **/reviews/*.md 0r ~/.vim/templates/review.md
"   augroup END
" endif
"
" " Exit commmits properly from nvr
" autocmd FileType gitcommit,gitrebase,gitconfig set bufhidden=delete
"
" " Ignore certain directories in ctrlp search
" let g:ctrlp_custom_ignore = 'node_modules'
"
" " Configure viminspector
" let g:vimspector_enable_mappings = 'HUMAN'
" let g:python2_host_prog = '/usr/bin/python'
" let g:python3_host_prog = '/opt/homebrew/bin/python3'
"
" " Something to do with language server stuff
" set completeopt=menu,menuone,noselect
