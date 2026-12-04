" ============================================================================ "
"  .vimrc
"  Author: Matthias Thubauville
"
"  Self-contained configuration managed via vim-plug:
"  https://github.com/junegunn/vim-plug
"
"  Requirements:
"  - git
"  - curl
" ============================================================================ "


" ---------------------------- First Things First ---------------------------- "

set nocompatible
set encoding=utf-8
scriptencoding utf-8

" Use comma as <leader> (more ergonomic on German keyboards)
let mapleader      = ','
let maplocalleader = '\'

" Clear custom autocmds whenever .vimrc is reloaded
augroup vimrc
  autocmd!
augroup END


" -------------------------------- Plug Setup -------------------------------- "

if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
        \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd vimrc VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')

  " Themes
  Plug 'altercation/vim-colors-solarized'
  Plug 'morhetz/gruvbox'

  " Plugins
  Plug 'AndrewRadev/linediff.vim'               " :Linediff to diff selected line ranges
  Plug 'Raimondi/delimitMate'                   " Auto-close brackets, quotes, etc.
  Plug 'avakhov/vim-yaml'                       " YAML syntax
  Plug 'bronson/vim-trailing-whitespace'        " Highlight and fix trailing whitespace
  Plug 'dense-analysis/ale'                     " Asynchronous syntax checking / linting
  Plug 'easymotion/vim-easymotion'              " Quick jump motions (invoked with 's')
  Plug 'ekalinin/Dockerfile.vim'                " Dockerfile syntax highlighting
  Plug 'ervandew/supertab'                      " Tab completion
  Plug 'godlygeek/tabular'                      " Text alignment (:Tabularize)
  Plug 'hashivim/vim-terraform'                 " Terraform syntax & tooling
  Plug 'inkarkat/vim-AdvancedSorters'           " Sort blocks of text
  Plug 'inkarkat/vim-LineJuggler'               " Move/duplicate lines and blocks
  Plug 'inkarkat/vim-ingo-library'              " Shared library for inkarkat plugins
  Plug 'inkarkat/vim-mark'                      " Highlight multiple words simultaneously
  Plug 'inkarkat/vim-visualrepeat'              " Repeat visual-mode commands with '.'
  Plug 'jlanzarotta/bufexplorer'                " Buffer explorer
  Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }  " FZF binary & runtime plugin
  Plug 'junegunn/fzf.vim'                       " FZF Vim commands (:Files, :Buffers, :Rg, ...)
  Plug 'junegunn/vim-easy-align'                " Interactive text alignment
  Plug 'kshenoy/vim-signature'                  " Display and toggle marks in the gutter
  Plug 'martinda/Jenkinsfile-vim-syntax'        " Jenkinsfile syntax
  Plug 'mattn/emmet-vim'                        " HTML/CSS abbreviation expansion
  Plug 'mbbill/undotree'                        " Graphical undo tree (pure Vimscript)
  Plug 'mhinz/vim-startify'                     " Start screen with bookmarks & MRU files
  Plug 'mileszs/ack.vim'                        " Search via rg/ag into quickfix list
  Plug 'mustache/vim-mustache-handlebars'       " Mustache & Handlebars (Helm/K8s templates)
  Plug 'nathanaelkane/vim-indent-guides'        " Visual indentation guides (<leader>ig)
  Plug 'preservim/tagbar'                       " Code outline sidebar (requires ctags)
  Plug 'preservim/vim-markdown'                 " Markdown syntax & folding
  Plug 'rodjek/vim-puppet'                      " Puppet syntax
  Plug 'tomtom/tcomment_vim'                    " Quickly comment / uncomment lines
  Plug 'tpope/vim-fugitive'                     " Git wrapper (http://vimcasts.org/episodes/fugitive-vim-resolving-merge-conflicts-with-vimdiff/)
  Plug 'tpope/vim-vinegar'                      " Enhanced netrw filesystem explorer
  Plug 'vim-airline/vim-airline'                " Lightweight status & tab line
  Plug 'vim-ruby/vim-ruby'                      " Ruby syntax & indentation
  Plug 'will133/vim-dirdiff'                    " Recursively compare directories

call plug#end()


" ------------------------------- F1-F12 Keys -------------------------------- "
" F1:  Help (built-in)
" F2:  -
" F3:  -
" F4:  -
" F5:  Toggle relative line numbers
" F6:  Toggle Undotree
" F7:  Open BufExplorer (vertical split)
" F8:  Toggle Tagbar
" F9:  -
" F10: Toggle light / dark background (:Invbg)
" F11: -
" F12: -

nnoremap <F5>  :set relativenumber!<CR>
nnoremap <F6>  :UndotreeToggle<CR>
nnoremap <F7>  :BufExplorerVerticalSplit<CR>
nnoremap <F8>  :TagbarToggle<CR>
nnoremap <F10> :Invbg<CR>


" ----------------------------- Plugin Settings ------------------------------ "

" FZF
let g:fzf_layout = { 'down': '~50%' }
nnoremap <C-p>     :Files<CR>
nnoremap <leader>b :Buffers<CR>

" Augment :Ag with a toggleable preview window:
"   :Ag  - hidden preview on the right (toggle with '?')
"   :Ag! - fullscreen with preview window above
command! -bang -nargs=* Ag
      \ call fzf#vim#ag(<q-args>,
      \   <bang>0 ? fzf#vim#with_preview({'options': '--delimiter : --nth 4..'}, 'up:60%')
      \           : fzf#vim#with_preview({'options': '--delimiter : --nth 4..'}, 'right:50%:hidden', '?'),
      \   <bang>0)

" Trailing whitespace
nnoremap <leader>w :FixWhitespace<CR>
xnoremap <leader>w :FixWhitespace<CR>

" Emmet (HTML/CSS only)
let g:user_emmet_install_global = 0
autocmd vimrc FileType html,css EmmetInstall

" Airline
let g:airline#extensions#tabline#enabled = 1

" Ack (prefer ripgrep, fall back to ag)
if executable('rg')
  let g:ackprg = 'rg --vimgrep'
elseif executable('ag')
  let g:ackprg = 'ag --vimgrep'
endif

" Indent guides
let g:indent_guides_enable_on_vim_startup = 1
" let g:indent_guides_auto_colors = 0
" autocmd vimrc VimEnter,Colorscheme * hi IndentGuidesOdd  guibg=red   ctermbg=3
" autocmd vimrc VimEnter,Colorscheme * hi IndentGuidesEven guibg=green ctermbg=4

" EasyMotion
let g:EasyMotion_do_mapping = 0               " Disable default mappings
let g:EasyMotion_smartcase  = 1               " Case-sensitive when uppercase is typed
" Bi-directional 2-char jump: s{char}{char}{label}
" (Alternative 1-char jump: nmap s <Plug>(easymotion-s))
nmap s         <Plug>(easymotion-s2)
map  <leader>j <Plug>(easymotion-j)
map  <leader>k <Plug>(easymotion-k)

" ALE (asynchronous linting)
let g:ale_set_signs           = 1
let g:ale_set_loclist         = 1
let g:ale_open_list           = 0
let g:ale_lint_on_enter       = 0
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_insert_leave = 1
let g:ale_lint_on_save        = 1

" Tagbar
let g:tagbar_autoclose = 1
let g:tagbar_autofocus = 1

" Startify
let g:startify_bookmarks = [{'vimrc': '~/.vimrc'}]
if filereadable(expand('~/.zshrc'))
  call add(g:startify_bookmarks, {'zshrc': '~/.zshrc'})
endif
if filereadable(expand('~/.bashrc'))
  call add(g:startify_bookmarks, {'bashrc': '~/.bashrc'})
endif
autocmd vimrc User Startified nnoremap <buffer> u :PlugUpdate<CR>
autocmd vimrc User Startified nnoremap <buffer> U :PlugUpgrade<CR>


" ----------------------------- General Settings ----------------------------- "

" Buffers, editing & history
set hidden                                    " Switch buffers without saving
set virtualedit=onemore                       " Allow cursor one column past end of line
set backspace=indent,eol,start                " Intuitive backspace in Insert mode
set history=1000                              " Command-line history size
set undolevels=1000                           " Maximum undo steps
set tabpagemax=15                             " Maximum tabs opened with -p
" set mouse=a                                 " Enable mouse support
" set regexpengine=1                          " Fallback regex engine (if Ruby syntax slows down)
" set showmode                                " Display current mode (handled by airline)
" set list                                    " Show invisible characters

" Centralized backup, swap, and persistent undo directories
for s:dir in ['backup', 'swap', 'undo']
  let s:path = expand('~/.vim/' . s:dir)
  if !isdirectory(s:path)
    silent call mkdir(s:path, 'p')
  endif
endfor
unlet s:dir s:path

set backup
set backupdir=~/.vim/backup
set directory=~/.vim/swap//
if has('persistent_undo')
  set undodir=~/.vim/undo//
  set undofile
endif

" Indentation (2 spaces, no hard tabs)
set expandtab
set shiftwidth=2
set tabstop=2
set softtabstop=2
set autoindent

" Diff behavior (vertical splits, ignore whitespace, modern algorithms)
if exists('&diffopt')
  set diffopt+=vertical,iwhite
  " Guard with try/catch: macOS system Vim strips xdiff while still reporting
  " patch-8.1.0360+, causing E474 on algorithm:patience.
  if has('patch-8.1.0360')
    try
      set diffopt+=algorithm:patience
    catch /E474:/
    endtry
  endif
  if has('patch-9.1.1009')
    try
      set diffopt+=linematch:60
    catch /E474:/
    endtry
  endif
endif

" General autocmds
" Auto-equalize splits on terminal resize
autocmd vimrc VimResized * wincmd =
" Enforce 2-space indentation for YAML
autocmd vimrc FileType yaml setlocal ts=2 sts=2 sw=2 expandtab
" autocmd vimrc BufWritePost .vimrc source $MYVIMRC


" ---------------------------- Interface Settings ---------------------------- "

" Layout & wrapping
set number                                    " Show line numbers
set laststatus=2                              " Always display status line (vim-airline)
set winminheight=0                            " Allow collapsed splits (0 lines tall)
set textwidth=0                               " Do not auto-insert hard linebreaks
set wrapmargin=0
" set wrap                                    " Soft-wrap long lines
" set linebreak                               " Wrap only at word boundaries
if has('gui_running')
  set linespace=0                             " No extra vertical spacing between rows
endif

" Search & matching
set showmatch                                 " Briefly jump to matching bracket
set incsearch                                 " Incremental search as you type
set hlsearch                                  " Highlight all search matches
set ignorecase                                " Case-insensitive search...
set smartcase                                 " ...unless pattern contains uppercase

" Command-line completion
set wildmenu                                  " Enhanced tab-completion menu
set wildmode=list:longest,full                " List matches, complete longest common prefix, then cycle

" Cursor & scrolling
set whichwrap=b,s,h,l,<,>,[,]                 " Allow backspace/arrows/h/l to wrap across lines
set scrolloff=3                               " Keep at least 3 lines visible above/below cursor


" ---------------------------- Folding & Helpers ----------------------------- "

" Fold method references:
" set foldenable
" set foldmethod=manual | indent | syntax | marker

" Toggle folding mode between syntax and manual
function! s:ToggleFold()
  if &foldmethod ==# 'manual'
    let &l:foldmethod = 'syntax'
  else
    let &l:foldmethod = 'manual'
  endif
  echo 'foldmethod is now ' . &l:foldmethod
endfunction


" ------------------------------- Keybindings -------------------------------- "

" Editing & escaping
"   ;;        - Quick escape from Insert mode
"   Y         - Yank to end of line (consistent with D and C)
"   Q         - Replay macro stored in register 'q'
"   > / <     - Keep visual selection after indenting
inoremap ;; <Esc>
nnoremap Y  y$
nnoremap Q  @q
xnoremap >  >gv
xnoremap <  <gv
" Quickly edit a macro in register:
" nnoremap <leader>Q :<C-u><C-r>='let @'. v:register .' = '. string(getreg(v:register))<CR><C-f><Left>

" Saving & buffers
"   <leader>s        - Save only if modified
"   <leader><leader> - Swap to alternate (previous) buffer
"   <C-n> / <C-b>    - Next / previous buffer
"   :w!!             - Write file via sudo when opened without privileges
nnoremap <leader>s        :update<CR>
nnoremap <leader><leader> <C-^>
nnoremap <C-n>            :bnext<CR>
nnoremap <C-b>            :bprev<CR>
cnoremap <expr> w!! (getcmdtype() ==# ':' && getcmdline() ==# '')
      \ ? 'w !sudo tee > /dev/null %:S'
      \ : 'w!!'

" Navigation & search
"   j / k            - Move by display lines unless a count is given (e.g. 5j)
"                      (Hint: use `gq` to hard-wrap lines to 80 characters)
"   n / N            - Always search forward ('n') and backward ('N')
"   <C-n> / <C-p>    - Filter command-line history
"   <leader>q        - Clear search highlighting
"   <C-l>            - Redraw screen
nnoremap <expr> j  (v:count == 0 ? 'gj' : 'j')
nnoremap <expr> k  (v:count == 0 ? 'gk' : 'k')
nnoremap <expr> n  'Nn'[v:searchforward]
nnoremap <expr> N  'nN'[v:searchforward]
cnoremap <C-n>     <Down>
cnoremap <C-p>     <Up>
nnoremap <leader>q :nohlsearch<CR>
nnoremap <C-l>     :redraw!<CR>

" Toggles
"   <leader>ff - Folding mode (syntax / manual)
"   <leader>N  - Line wrapping
"   <leader>D  - Scrollbind
"   <leader>l  - Line numbers
"   <leader>d  - Diff mode across splits
"   <leader>p  - Paste mode
nnoremap <leader>ff :call <SID>ToggleFold()<CR>
nnoremap <leader>N  :set wrap!<CR>
nnoremap <leader>D  :set scb!<CR>
nnoremap <leader>l  :set number!<CR>
nnoremap <leader>d  :windo set diff!<CR>
nnoremap <leader>p  :set paste!<CR>
" nnoremap <leader>c :set cursorline! cursorcolumn!<CR>

" Diff mode shortcuts (jump between hunks with ] / [ only when diffing)
nnoremap <expr> ] &diff ? ']c' : ']'
nnoremap <expr> [ &diff ? '[c' : '['


" -------------------------------- Color Fun --------------------------------- "

" Enable 24-bit truecolor where supported (skip macOS Terminal.app & Linux VT)
if has('termguicolors') && $TERM_PROGRAM !=# 'Apple_Terminal' && &term !=# 'linux'
  if !has('gui_running') && &term =~# '^\%(screen\|tmux\)'
    let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
    let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  endif
  set termguicolors
elseif !has('gui_running') && &term !=# 'linux'
  set t_Co=256
endif

function! SetupSolarized()
  let g:solarized_termcolors = 256
  let g:solarized_contrast   = 'high'         " low | normal | high
  let g:solarized_visibility = 'high'         " low | normal | high
  silent! colorscheme solarized
  hi CursorLine   term=bold cterm=bold ctermbg=darkgrey ctermfg=white guibg=darkgrey guifg=white
  hi CursorColumn term=bold cterm=bold ctermbg=darkgrey ctermfg=white guibg=darkgrey guifg=white
endfunction

function! SetupGruvbox()
  silent! colorscheme gruvbox
  hi CursorLine   term=bold cterm=bold ctermbg=darkgrey ctermfg=white guibg=darkgrey guifg=white
  hi CursorColumn term=bold cterm=bold ctermbg=darkgrey ctermfg=white guibg=darkgrey guifg=white
endfunction

function! LightBG()
  set background=light
  " call SetupSolarized()
  call SetupGruvbox()
  " let g:airline_theme = 'solarized'
  let g:airline_theme = 'gruvbox'
endfunction

function! DarkBG()
  set background=dark
  " call SetupSolarized()
  call SetupGruvbox()
  let g:airline_theme = 'gruvbox'
endfunction

function! ReverseBackground()
  if &background ==# 'light'
    call DarkBG()
  else
    call LightBG()
  endif
  if exists(':AirlineRefresh')
    AirlineRefresh
  endif
  if exists(':IndentGuidesEnable')
    IndentGuidesEnable
  endif
endfunction

command! Invbg call ReverseBackground()

" Default theme
call DarkBG()
" call LightBG()


" ----------------------------- Custom Functions ----------------------------- "

" :[range]SortGroup[!] [n|f|o|b|x] /{pattern}/
"   e.g. :SortGroup /^header/
"   e.g. :SortGroup n /^header/
" See :help :sort for flag details.
function! s:sort_by_header(bang, pat) range
  let pat  = a:pat
  let opts = ''

  if pat =~# '^\s*[nfxbo]\s'
    let opts = matchstr(pat, '^\s*\zs[nfxbo]')
    let pat  = matchstr(pat, '^\s*[nfxbo]\s*\zs.*')
  endif

  let pat = substitute(pat, '^\s*', '', '')
  let pat = substitute(pat, '\s*$', '', '')
  let sep = '/'

  if len(pat) > 0 && pat[0] ==# matchstr(pat, '.$') && pat[0] =~# '\W'
    let [sep, pat] = [pat[0], pat[1:-2]]
  endif
  if pat ==# ''
    let pat = @/
  endif

  let ranges = []
  execute a:firstline . ',' . a:lastline . 'g' . sep . pat . sep . 'call add(ranges, line("."))'

  let converters = {
        \ 'n': {s -> str2nr(matchstr(s, '-\?\d\+.*'))},
        \ 'x': {s -> str2nr(matchstr(s, '-\?\%(0[xX]\)\?\x\+.*'), 16)},
        \ 'o': {s -> str2nr(matchstr(s, '-\?\%(0\)\?[0-7]\+.*'), 8)},
        \ 'b': {s -> str2nr(matchstr(s, '-\?\%(0[bB]\)\?[01]\+.*'), 2)},
        \ 'f': {s -> str2float(matchstr(s, '-\?\d\+.*'))},
        \ }

  let arr = []
  for i in range(len(ranges))
    let end     = max([get(ranges, i + 1, a:lastline + 1) - 1, ranges[i]])
    let line    = getline(ranges[i])
    let d       = {}
    let d.key   = call(get(converters, opts, {s -> s}), [strpart(line, match(line, pat))])
    let d.group = getline(ranges[i], end)
    call add(arr, d)
  endfor

  call sort(arr, {a, b -> a.key == b.key ? 0 : (a.key < b.key ? -1 : 1)})
  if a:bang
    call reverse(arr)
  endif

  let lines = []
  call map(arr, 'extend(lines, v:val.group)')
  if !empty(lines)
    let start = max([a:firstline, get(ranges, 0, 0)])
    call setline(start, lines)
    call setpos("'[", [0, start, 1, 0])
    call setpos("']", [0, start + len(lines) - 1, 1, 0])
  endif
endfunction

command! -range=% -bang -nargs=+ SortGroup
      \ <line1>,<line2>call <SID>sort_by_header(<bang>0, <q-args>)
