augroup autocommands
    autocmd!
    " go to first change - having a check for &diff resulted in weird errors
    " when there was a change on the first line, but as ]c[c doesn't do
    " anything when not in diff mode it's ok without
    autocmd VimEnter     *                 normal ]c[c
    " update diff on save
    autocmd BufWritePost *                 if &diff | diffupdate | endif
    " make sure diff is disabled when windows close, so hidden buffers don't
    " stay in the diff
    autocmd WinClosed    *                 if getwinvar(str2nr(expand('<amatch>')), '&diff') | call win_execute(str2nr(expand('<amatch>')), 'diffoff') | endif
    " do not fold in diff mode
    autocmd DiffUpdated  *                 if &diff | set nofoldenable | endif
    " exit insert mode immediately while keeping leader and esc maps intact in
    " other modes
    autocmd InsertEnter  *                 set timeoutlen=0
    autocmd InsertLeave  *                 set timeoutlen=1000
    " write files automatically when focus is lost
    autocmd FocusLost    *                 stopinsert | silent! wall!
    " for breuckelen/vim-resize
    autocmd BufEnter     *                 let g:resize_count = 5
    " highlight yanked and put text
    autocmd TextYankPost *                 silent! lua vim.hl.hl_op { higroup='Search', timeout=1000 }
    autocmd TextPutPost  *                 silent! lua vim.hl.hl_op { higroup='Search', timeout=1000 }
    " trim newlines at the end of the file - uses \v to avoid regex escaping
    autocmd BufWritePre  *                 silent! :%s#\v($\n)+%$##
    " exit vim-visual-multi on save
    autocmd BufWrite     *                 try | silent call vm#reset() | catch | endtry
    " show diagnostic after `updatetime` milliseconds
    autocmd CursorHold   *                 lua vim.diagnostic.open_float({focus=false, scope="cursor"})
augroup END
