" Fluxa syntax highlight

if exists("b:current_syntax")
  finish
endif

" ── Comments ─────────────────────────────
syntax match fluxaComment "//.*$"

" ── Strings ──────────────────────────────
syntax region fluxaString start=+"+ skip=+\\\\\|\\"+ end=+"+
syntax match fluxaEscape "\\\\[nt\"\\]" contained containedin=fluxaString

" ── Keywords ─────────────────────────────
syntax keyword fluxaKeyword return if else while for import as in typeof prst free danger err

" ── Types ────────────────────────────────
syntax keyword fluxaType int float str bool char arr dyn

" ── Constants ────────────────────────────
syntax keyword fluxaConstant true false nil

" ── Numbers ──────────────────────────────
syntax match fluxaNumber "\v\d+(\.\d+)?"

" ── Operators ────────────────────────────
syntax match fluxaOperator "==\|!=\|<=\|>=\|<\|>\|=\|\+\|-\|\*\|/\|%"

" ── Function declarations ────────────────
syntax match fluxaFnDecl "\v\<fn\>\s+\zs[a-zA-Z_][a-zA-Z0-9_]*"
syntax keyword fluxaFnKeyword fn

" ── Block declarations ───────────────────
syntax match fluxaBlockName "\v\<Block\>\s+\zs[A-Za-z_][A-Za-z0-9_]*"
syntax keyword fluxaBlockKeyword Block

" ── Function calls ───────────────────────
syntax match fluxaFunctionCall "\v[a-zA-Z_][a-zA-Z0-9_]*\ze\s*\("

" ── Object properties ────────────────────
syntax match fluxaProperty "\v[a-zA-Z_][a-zA-Z0-9_]*\ze\."

" ── Block references (Tipos com letra maiúscula) ─
syntax match fluxaClass "\v\<[A-Z][A-Za-z0-9_]*\>"

" ── Highlight links ──────────────────────
highlight default link fluxaComment Comment
highlight default link fluxaString String
highlight default link fluxaEscape SpecialChar

highlight default link fluxaKeyword Keyword
highlight default link fluxaType Type
highlight default link fluxaConstant Constant
highlight default link fluxaNumber Number
highlight default link fluxaOperator Operator

highlight default link fluxaFnKeyword Keyword
highlight default link fluxaFnDecl Function

highlight default link fluxaBlockKeyword Keyword
highlight default link fluxaBlockName Type

highlight default link fluxaFunctionCall Function
highlight default link fluxaProperty Identifier
highlight default link fluxaClass Type

let b:current_syntax = "fluxa"