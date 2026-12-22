" disable implicit yanking in normal mode
nnoremap c  "_c
nnoremap d  "_d
nnoremap C  "_C
nnoremap D  "_D
" disable implicit yanking in visual mode
vnoremap c  "_c
vnoremap d  "_d
vnoremap C  "_C
vnoremap D  "_D
" ...especially for pasting - P in Visual mode does not yank the replaced text
"vnoremap p P
" yank to and paste from system clipboard
set clipboard=unnamedplus
" yank and put the cursor on the last character of selection
vnoremap y y`>
