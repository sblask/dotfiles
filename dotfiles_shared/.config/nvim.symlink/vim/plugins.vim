scriptencoding utf-8

let g:ackprg = 'rg --color never --column'
cnoreabbrev rg Gcd <bar> Ack!


let g:airline_powerline_fonts = 0
let g:airline_theme = 'luna'

let g:airline_extensions = [
\ 'tabline',
\ ]

let g:airline#extensions#tabline#buffer_idx_mode = 1
let g:airline#extensions#tabline#buffer_min_count = 2
let g:airline#extensions#tabline#show_buffers = 1

let g:airline#extensions#default#layout = [
\    [ 'a', 'c' ],
\    [ 'z', 'error', 'warning' ],
\ ]

let g:airline_section_c = airline#section#create_left(['%{getcwd()}', '%n: %f'])
let g:airline_section_z = '%l/%L : %c'


let g:ansible_ftdetect_filename_regex = 'ignore-filenames'


let base16colorspace=256

function! s:base16_customize() abort
  "             group,                           guifg,          guibg,          ctermfg,          ctermbg,          attr

  call Base16hi('CurSearch',                     g:base16_gui01, g:base16_gui09, g:base16_cterm01, g:base16_cterm09)
  call Base16hi('Cursor',                        '',             g:base16_gui09, '',               g:base16_cterm09)
  call Base16hi('DiffText',                      g:base16_gui09, '',             g:base16_cterm09, '')
  call Base16hi('FoldColumn',                    '',             'NONE',         '',               'NONE')
  call Base16hi('LineNr',                        '',             'NONE',         '',               'NONE')
  " diff colours and search highlight replace these colours but not the underline
  call Base16hi('MCursor',                       g:base16_gui01, g:base16_gui09, g:base16_cterm01, g:base16_cterm09, 'underline')
  call Base16hi('MCursorVisual',                 g:base16_gui01, g:base16_gui09, g:base16_cterm01, g:base16_cterm09, 'underline')
  call Base16hi('MatchParen',                    '',             'NONE',         '',               'NONE',           'underline')
  call Base16hi('SignColumn',                    '',             'NONE',         '',               'NONE')
  call Base16hi('SpellBad',                      '',             'NONE',         '',               'NONE',           'undercurl')
  call Base16hi('TreesitterContext',             '',             g:base16_gui01, '',               g:base16_cterm01)
  call Base16hi('TreesitterContextLineNumber',   '',             g:base16_gui01, '',               g:base16_cterm01)
  call Base16hi('VertSplit',                     '',             'NONE',         '',               'NONE')
  call Base16hi('MulticursorSign',               g:base16_gui09, 'NONE',         g:base16_cterm09, 'NONE')
  call Base16hi('YankDiff',                      '',             '',             '',               '',               'reverse')

endfunction

augroup on_change_colorschema
  autocmd!
  autocmd ColorScheme * call s:base16_customize()
augroup END

colorscheme base16-eighties


let g:fzf_nvim_statusline = 0


let g:netrw_banner = 0 " no header, toggle with I
let g:netrw_liststyle = 3 " tree view


let g:VM_maps = {}
let g:VM_maps['Align'] = '<leader>a'
let g:VM_maps['Duplicate'] = ''
let g:VM_maps['Find Subword Under'] = '' " unset this to make VMVisualBlock work
let g:VM_maps['Remove Region'] = '<c-x>'
let g:VM_maps['Skip Region'] = '<c-s>'

function VMVisualBlock() abort
    if mode() ==# ''
        return "\<Plug>(VM-Visual-Cursors)"
    else
        return "\<Plug>(VM-Find-Subword-Under)"
    endif
endfunction
xmap <expr> <c-n> VMVisualBlock()

augroup visual_multi_autocommands
    autocmd!
    autocmd User visual_multi_mappings nmap <buffer> p "+<Plug>(VM-p-Paste)
augroup END
