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
" Sync the unnamed register with the system clipboard instead of setting
" 'clipboard'. With 'clipboard' set, p at extra multicursor cursors does not
" paste the system clipboard but an old copy of the unnamed register
set clipboard=
augroup clipboard_sync
    autocmd!
    " yanks (not from extra cursors or into named registers) go to the clipboard
    autocmd TextYankPost         * if v:event.operator ==# 'y' && v:event.regname ==# '' && !v:cascading | call setreg('+', v:event.regcontents, v:event.regtype) | endif
    " text copied elsewhere is pasted with p
    autocmd VimEnter,FocusGained * call setreg('"', getreg('+'), getregtype('+'))
augroup END
" yank and put the cursor on the last character of selection
vnoremap y y`>
