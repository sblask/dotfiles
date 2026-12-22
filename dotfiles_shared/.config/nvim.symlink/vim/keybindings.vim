" usable backspace in insert mode
set backspace=indent,eol,start
" confirm completion with enter
inoremap <expr> <CR> pumvisible() ? "<C-Y>" : "<CR>"
inoremap <expr> <TAB> pumvisible() ? "<C-N>" : "<TAB>"
inoremap <expr> <S-TAB> pumvisible() ? "<C-P>" : "<TAB>"
" better redo combination
nnoremap U <C-R>
" Disable page up and down
noremap <PageUp>   <nop>
noremap <PageDown> <nop>

" spell checking with suggestion box
nnoremap z= a<C-X><C-S>
" add new lines without switching to insert mode
