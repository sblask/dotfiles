" enable mouse
set mouse=a

" no paste with middle click
map <MiddleMouse> <LeftMouse>
map! <MiddleMouse> <LeftMouse>
map <2-MiddleMouse> <LeftMouse>
map! <2-MiddleMouse> <LeftMouse>
map <3-MiddleMouse> <LeftMouse>
map! <3-MiddleMouse> <LeftMouse>

" enable Command-click as replacement for Ctrl-click (toggle multicursor) as
" iTerm2 uses that for its context menu
nnoremap <M-LeftMouse> <C-LeftMouse>
