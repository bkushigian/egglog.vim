" Vim syntax file
" Language:    egglog
" Filenames:   *.egg, *.egglog
" URL:         https://github.com/egraphs-good/egglog

if exists("b:current_syntax")
  finish
endif

syn case match

" Egglog identifiers are Lisp-y: letters, digits, and many symbol characters.
" Set syn iskeyword broadly so `syn keyword` / `\<...\>` work for dashed names
" like `set-insert`, operator-words like `=>`, etc.
syn iskeyword @,48-57,192-255,_,-,!,?,*,+,/,<,>,=,.,&

" --- Comments -------------------------------------------------------------
syn keyword egglogTodo    contained TODO FIXME XXX NOTE HACK
syn match   egglogComment ";.*$" contains=egglogTodo,@Spell

" --- Strings --------------------------------------------------------------
syn region  egglogString  start=+"+ skip=+\\.+ end=+"+ oneline contains=@Spell

" --- Numbers --------------------------------------------------------------
syn match   egglogFloat   "\<-\=\d\+\.\d\+\%([eE][+-]\=\d\+\)\=\>"
syn match   egglogFloat   "\<-\=\d\+[eE][+-]\=\d\+\>"
syn match   egglogNumber  "\<-\=\d\+\>"

" --- Booleans -------------------------------------------------------------
syn keyword egglogBoolean true false

" --- Keyword arguments (`:ruleset`, `:when`, `:cost`, `:merge`, ...) -------
syn match   egglogKeywordArg ":[A-Za-z][A-Za-z0-9_!?*+/<>=.&-]*"

" --- Forms that introduce a named definition -----------------------------
" The name following the form keyword gets highlighted as its own group.
syn keyword egglogDefine function    nextgroup=egglogFuncName    skipwhite skipnl skipempty
syn keyword egglogDefine constructor nextgroup=egglogFuncName    skipwhite skipnl skipempty
syn keyword egglogDefine relation    nextgroup=egglogFuncName    skipwhite skipnl skipempty
syn keyword egglogDefine datatype    nextgroup=egglogTypeName    skipwhite skipnl skipempty
syn keyword egglogDefine datatype*   nextgroup=egglogTypeName    skipwhite skipnl skipempty
syn keyword egglogDefine sort        nextgroup=egglogTypeName    skipwhite skipnl skipempty
syn keyword egglogDefine ruleset     nextgroup=egglogRulesetName skipwhite skipnl skipempty
syn keyword egglogDefine unstable-combined-ruleset nextgroup=egglogRulesetName skipwhite skipnl skipempty
syn keyword egglogDefine let         nextgroup=egglogVarName     skipwhite skipnl skipempty

syn match   egglogFuncName    "[^ \t\n()\";]\+" contained
syn match   egglogTypeName    "[^ \t\n()\";]\+" contained
syn match   egglogRulesetName "[^ \t\n()\";]\+" contained
syn match   egglogVarName     "[^ \t\n()\";]\+" contained

" --- Other top-level / action keywords -----------------------------------
syn keyword egglogStatement rule rewrite birewrite
syn keyword egglogStatement set delete union subsume panic
syn keyword egglogStatement run run-schedule simplify
syn keyword egglogStatement check check-proof fail
syn keyword egglogStatement extract query-extract
syn keyword egglogStatement print-function print-size print-stats print-table
syn keyword egglogStatement input output
syn keyword egglogStatement push pop
syn keyword egglogStatement include
syn keyword egglogStatement set-option
syn keyword egglogStatement calc

" --- Schedule combinators -------------------------------------------------
syn keyword egglogConditional saturate seq repeat

" --- Built-in types -------------------------------------------------------
syn keyword egglogType i64 f64 String Bool Unit Rational
syn keyword egglogType Map Set Vec BigInt BigRat

" --- Built-in functions / operators --------------------------------------
syn keyword egglogBuiltin and or not xor
syn keyword egglogBuiltin min max abs log2
syn keyword egglogBuiltin bitand bitor bitxor bitshl bitshr
syn keyword egglogBuiltin replace
syn keyword egglogBuiltin set-empty set-insert set-of set-union set-diff
syn keyword egglogBuiltin set-intersect set-remove set-contains set-not-contains
syn keyword egglogBuiltin set-length set-get
syn keyword egglogBuiltin map-empty map-insert map-get map-contains
syn keyword egglogBuiltin map-not-contains map-remove map-length
syn keyword egglogBuiltin vec-empty vec-of vec-push vec-pop vec-append
syn keyword egglogBuiltin vec-contains vec-not-contains vec-length vec-get vec-set
syn keyword egglogBuiltin to-string from-string to-f64 to-i64 from-i64

" Operator symbols (valid as keywords because they are in syn iskeyword above)
syn keyword egglogOperator = != < > <= >= =>
syn keyword egglogOperator + - * / %

" --- Highlight links ------------------------------------------------------
hi def link egglogComment      Comment
hi def link egglogTodo         Todo
hi def link egglogString       String
hi def link egglogNumber       Number
hi def link egglogFloat        Float
hi def link egglogBoolean      Boolean
hi def link egglogKeywordArg   Special
hi def link egglogDefine       Keyword
hi def link egglogFuncName     Function
hi def link egglogTypeName     Type
hi def link egglogRulesetName  Identifier
hi def link egglogVarName      Identifier
hi def link egglogStatement    Statement
hi def link egglogConditional  Conditional
hi def link egglogType         Type
hi def link egglogBuiltin      Function
hi def link egglogOperator     Operator

let b:current_syntax = "egglog"
