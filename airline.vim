set laststatus=2
set noshowmode
let g:airline_extensions = ['fzf', 'keymap', 'netrw', 'quickfix', 'searchcount', 'term', 'whitespace', 'wordcount']
let g:airline_left_sep = ''
let g:airline_right_sep = ''
let g:airline#extensions#default#section_truncate_width = {'b': 40, 'y': 40, 'warning': 80}

" Refresh the branch on entry, never during a statusline redraw.
function! s:UpdateBranch() abort
    let b:status_branch = ''
    if &buftype !=# '' || empty(expand('%')) || !executable('git')
        return
    endif
    let head = systemlist('git -C ' . shellescape(expand('%:p:h')) . ' symbolic-ref --quiet --short HEAD')
    if !v:shell_error && !empty(head)
        let b:status_branch = ' ' . head[0]
    endif
endfunction

augroup StatusBranch
    autocmd!
    autocmd BufEnter,FocusGained,ShellCmdPost * call s:UpdateBranch()
augroup END

function! StatusFileInfo() abort
    if winwidth(0) < 120 || &buftype !=# ''
        return &filetype
    endif
    let bytes = max([0, line2byte(line('$') + 1) - 1])
    let size = bytes < 1024 ? bytes . 'B'
                \ : bytes < 1048576 ? printf('%.2fKiB', bytes / 1024.0)
                \ : printf('%.2fMiB', bytes / 1048576.0)
    return printf('%s %s[%s] %s', &filetype, empty(&fileencoding) ? &encoding : &fileencoding, &fileformat, size)
endfunction

let g:airline_section_b = "%{get(b:, 'status_branch', '')}"
let g:airline_section_c = '%<%{empty(bufname()) ? "[No Name]" : expand(winwidth(0) < 140 ? "%" : "%:p")}%m%r'
let g:airline_section_x = ''
let g:airline_section_y = '%{StatusFileInfo()}'
let g:airline_section_z = '%2l:%-2v'
