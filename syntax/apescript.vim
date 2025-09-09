" ApeScript syntax highlighting for Vim/Neovim

if exists("b:current_syntax")
  finish
endif

" --- Sync (helps big files) ---
syntax sync minlines=500

" --- Comments ---
syn match  apescriptComment "//.*" contains=@Spell
syn region apescriptCommentBlock start="/\*" end="\*/" contains=@Spell

" --- Strings & escapes ---
syn match  apescriptEscape "\\\(x[0-9A-Fa-f]\{2}\|u[0-9A-Fa-f]\{4}\|u{[0-9A-Fa-f]\+}\|[0-2][0-7]\{0,2}\|3[0-6][0-7]\?\|37[0-7]\?\|[4-7][0-7]\?\|.\)"
syn region apescriptStringD start=+"+ skip=+\\.+ end=+"+ contains=apescriptEscape
syn region apescriptStringS start=+'+ skip=+\\.+ end=+'+ contains=apescriptEscape
syn region apescriptStringB start=+`+ end=+`+ contains=apescriptEscape

" --- Numbers / addresses ---
syn match apescriptNumberHex "\<0[xX][0-9A-Fa-f]\+\>" containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn match apescriptNumberDec "\<[0-9_]\+\(\.[0-9_]\+\)\?\>" containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Booleans ---
syn keyword apescriptBoolean true false containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Globals ---
syn keyword apescriptGlobal this planner block msg containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Control / flow ---
syn keyword apescriptFlow callback continue break discard emit log return match type if for fork awaitAll require in
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Import syntax ---
syn keyword apescriptImport import from as is containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn region  apescriptImportBraces start="{" end="}" contains=apescriptTypeName,apescriptPunct,apescriptVarParam contained keepend
syn match   apescriptTypeName "\<[A-Z]\w*\>" contained containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Primitive / built-in types ---
syn match   apescriptTypePrimitive "\<\(address\|string\d*\|bytes\d*\|int\d*\|uint\d*\|bool\|hash\d*\|dec\d*\)\>"
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Variable declarations ---
syn keyword apescriptVarDecl let var const
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Modifiers ---
syn keyword apescriptAccess   external public view
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn keyword apescriptPayable  nonpayable payable
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn keyword apescriptReadonly constant
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn keyword apescriptScope    pure memory calldata offchain
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Declaration keywords (GLOBAL so always colored) ---
syn keyword apescriptDeclKW function fn entry method struct enum interface event
      \ containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- returns ---
syn keyword apescriptReturnsKW returns containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn region  apescriptReturns start="\<returns\>" end=")" contains=apescriptTypePrimitive,apescriptTypeName,apescriptVarParam,apescriptProp,apescriptPunct

" --- struct / enum / interface ---
syn match  apescriptTypeStruct "\<\(\u\|_\)\w*\>" contained
syn region apescriptStructDecl start="\<struct\>\s*\(\w\+\)\?\s*{" end="}"
      \ contains=apescriptTypePrimitive,apescriptVarParam,apescriptProp,apescriptPunct,apescriptComment,apescriptStringD,apescriptStringS,apescriptStringB,apescriptNumberHex,apescriptNumberDec

syn region apescriptEnumDecl start="\<enum\>\s\+\(\w\+\)\s*{" end="}"
      \ contains=apescriptEnumMember,apescriptPunct,apescriptComment
syn match  apescriptEnumMember "\<\w\+\>" contained

syn region apescriptInterfaceHdr start="\<interface\>\s\+\(\w\+\)\s\+\<is\>\s\+" end="{"me=e-1 contains=apescriptTypeName
syn region apescriptInterfaceBody start="{" end="}" contains=ALL

" --- event ---
syn keyword apescriptEventMod indexed containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- function / method decls ---
syn match   apescriptFuncName "\<\h\w*\>" contained
syn region  apescriptFuncDecl start="\<\(function\|fn\|entry\|method\)\>\s\+\(\h\w*\)\s*(" end="[;{]"me=e-1
      \ contains=apescriptDeclKW,apescriptFuncName,apescriptParams,apescriptAccess,apescriptPayable,apescriptReadonly,apescriptScope,apescriptPunct,apescriptTypePrimitive,apescriptTypeName,apescriptVarParam,apescriptProp,apescriptComment,apescriptNumberHex,apescriptNumberDec,apescriptReturnsKW,apescriptReturns
syn region  apescriptParams start="(" end=")" contained
      \ contains=apescriptTypePrimitive,apescriptTypeName,apescriptVarParam,apescriptProp,apescriptPunct,apescriptComment,apescriptNumberHex,apescriptNumberDec

" --- Variables / properties ---
syn match apescriptVarParam "\<_\w\+\>" containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock
syn match apescriptProp     "\.\zs\w\+\>" containedin=ALLBUT,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Calls ---
" IMPORTANT: Do NOT match calls inside function declarations; otherwise decl names
" get colored as calls. Exclude the decl/struct/interface/enum regions here:
syn match apescriptCall "\<\h\w*\>\s*\ze(" containedin=ALLBUT,apescriptFuncDecl,apescriptStructDecl,apescriptEnumDecl,apescriptInterfaceBody,apescriptStringD,apescriptStringS,apescriptStringB,apescriptComment,apescriptCommentBlock

" --- Punctuation ---
syn match apescriptPunct "[{}()\[\].,;=>]"

" --- Highlight links ---
hi def link apescriptComment         Comment
hi def link apescriptCommentBlock    Comment
hi def link apescriptStringD         String
hi def link apescriptStringS         String
hi def link apescriptStringB         String
hi def link apescriptEscape          SpecialChar

hi def link apescriptNumberHex       Number
hi def link apescriptNumberDec       Number
hi def link apescriptBoolean         Boolean

hi def link apescriptGlobal          Identifier

hi def link apescriptImport          Include
hi def link apescriptFlow            Keyword
hi def link apescriptReturns         Keyword
hi def link apescriptReturnsKW       Keyword

hi def link apescriptTypePrimitive   Type
hi def link apescriptTypeName        Type
hi def link apescriptAccess          StorageClass
hi def link apescriptPayable         Statement
hi def link apescriptReadonly        StorageClass
hi def link apescriptScope           StorageClass
hi def link apescriptVarDecl         StorageClass

hi def link apescriptDeclKW          Keyword
hi def link apescriptTypeStruct      Type
hi def link apescriptEnumMember      Identifier

hi! link apescriptFuncName           Identifier
hi def link apescriptFuncDecl        Normal

hi def link apescriptParams          Delimiter

hi def link apescriptVarParam        Identifier
hi def link apescriptProp            Identifier
hi def link apescriptCall            Function
hi def link apescriptPunct           Delimiter

let b:current_syntax = "apescript"

