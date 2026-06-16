" Normal mode
let s:N1 = [ '#2D2D2D' , '#BEB7FF' , 59  , 149 ] " guifg guibg ctermfg ctermbg
let s:N2 = [ '#9A9A9A' , '#2D2D2D' , 149 , 59  ] " guifg guibg ctermfg ctermbg
let s:N3 = [ '#9A9A9A' , '#1E1E1E' , 145 , 16  ] " guifg guibg ctermfg ctermbg

" Insert mode
let s:I1 = [ '#2D2D2D' , '#569CD6' , 59  , 74  ] " guifg guibg ctermfg ctermbg
let s:I2 = [ '#9A9A9A' , '#2D2D2D' , 74  , 59  ] " guifg guibg ctermfg ctermbg
let s:I3 = [ '#9A9A9A' , '#1E1E1E' , 145 , 16  ] " guifg guibg ctermfg ctermbg

" Visual mode
let s:V1 = [ '#2D2D2D' , '#57A64A' , 59  , 209 ] " guifg guibg ctermfg ctermbg
let s:V2 = [ '#9A9A9A' , '#2D2D2D' , 209 , 59  ] " guifg guibg ctermfg ctermbg
let s:V3 = [ '#9A9A9A' , '#1E1E1E' , 145 , 16  ] " guifg guibg ctermfg ctermbg

" Replace mode
let s:RE = [ '#2D2D2D' , '#F44747' , 59  , 203 ] " guifg guibg ctermfg ctermbg

let g:airline#themes#vs2022#palette = {}

let g:airline#themes#vs2022#palette.normal = airline#themes#generate_color_map(s:N1, s:N2, s:N3)

let g:airline#themes#vs2022#palette.insert = airline#themes#generate_color_map(s:I1, s:I2, s:I3)
let g:airline#themes#vs2022#palette.insert_replace = {
            \ 'airline_a': [ s:RE[0]   , s:I1[1]   , s:RE[1]   , s:I1[3]   , ''     ] }

let g:airline#themes#vs2022#palette.visual = airline#themes#generate_color_map(s:V1, s:V2, s:V3)

let g:airline#themes#vs2022#palette.replace = copy(g:airline#themes#vs2022#palette.normal)
let g:airline#themes#vs2022#palette.replace.airline_a = [ s:RE[0] , s:RE[1] , s:RE[2] , s:RE[3] , '' ]

let s:IA = [ s:N1[1] , s:N3[1] , s:N1[3] , s:N3[3] , '' ]
let g:airline#themes#vs2022#palette.inactive = airline#themes#generate_color_map(s:IA, s:IA, s:IA)
