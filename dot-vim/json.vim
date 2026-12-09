function! PrettifyJSON()
    let l:line = getline('.')

    let l:formatted = system('python3 -c "import sys, json; print(json.dumps(json.loads(sys.stdin.read()), indent=2))"', l:line)

    if v:shell_error == 0
        let l:lines = split(l:formatted, "\n")
        call setline('.', l:lines[0])
        if len(l:lines) > 1
            call append(line('.'), l:lines[1:])
        endif
    else
        echoerr "Invalid JSON on current line"
    endif
endfunction

function! MinifyJSON()
    let l:lines = getline(1, '$')
    let l:json_str = join(l:lines, "\n")

    let l:minified = system('python3 -c "import sys, json; print(json.dumps(json.loads(sys.stdin.read()), separators=(\",\", \":\")))"', l:json_str)

    if v:shell_error == 0
        let l:minified_line = substitute(l:minified, '\n$', '', '')
        call append(0, l:minified_line)
        execute '2,$delete'
    else
        echoerr "Invalid JSON block"
    endif
endfunction

" Optional: Define user commands
command! FormatJson call FormatJsonLine()
command! UnformatJson call UnformatJsonLine()

" Optional: Handy key mappings (e.g., <leader>fj and <leader>fu)
nnoremap <leader>fj :call FormatJsonLine()<CR>
nnoremap <leader>fu :call UnformatJsonLine()<CR>
