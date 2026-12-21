if exists("b:current_syntax")
    finish
endif

syn keyword govetVerb enable disable nextgroup=govetDeclaration skipwhite

syn region govetDeclaration start="(" end=")" skipwhite contains=govetScope
syn region govetDeclaration start="\S" end="$" skipwhite oneline contains=govetComment,govetScope

syn match govetScope "\S\+" skipwhite contained nextgroup=govetReference
syn match govetReference "\S\+" skipwhite contained

syn match govetComment "//.*$"

hi def link govetComment Comment
hi def link govetVerb Statement
hi def link govetScope Type
hi def link govetReference Underlined

let b:current_syntax = "govet"
