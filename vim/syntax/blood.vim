if exists("b:current_syntax")
  finish
endif

syn keyword bloodKeyword namespace fn let const type struct enum trait impl service layer bundle linear test extern
syn keyword bloodKeyword pub priv mut move view dyn needs fails provide requires ensures where default
syn keyword bloodKeyword defer errdefer scope fork race all is catch try fail assert
syn keyword bloodConditional if else match
syn keyword bloodRepeat for while loop in break continue return
syn keyword bloodBoolean true false
syn keyword bloodType u8 u16 u32 u64 u128 usize i8 i16 i32 i64 i128 f16 f32 f64 bool str buf simd Self
syn match bloodType "\<[A-Z][A-Za-z0-9_]*[a-z][A-Za-z0-9_]*\>"
syn match bloodConstant "\<[A-Z][A-Z0-9_]\+\>"
syn match bloodFunction "\(\<fn\s\+\)\@<=[A-Za-z0-9_.]\+"
syn match bloodAttribute "@[a-z_]\+"
syn match bloodNumber "\<\(0x[0-9a-fA-F_]\+\|0b[01_]\+\|[0-9][0-9_]*\(\.[0-9][0-9_]*\)\?\)\([uif][0-9]\+\)\?\>"
syn region bloodString start=+"+ skip=+\\.+ end=+"+ contains=bloodInterpolation
syn region bloodString start=+"""+ end=+"""+ contains=bloodInterpolation
syn match bloodInterpolation "\$\w\+\|\${[^}]*}" contained
syn match bloodCharacter "'\(\\.\|[^\\']\)'"
syn match bloodComment "//.*$" contains=bloodTodo
syn match bloodDocComment "///.*$" contains=bloodTodo
syn keyword bloodTodo TODO FIXME XXX contained

hi def link bloodKeyword Keyword
hi def link bloodConditional Conditional
hi def link bloodRepeat Repeat
hi def link bloodBoolean Boolean
hi def link bloodType Type
hi def link bloodConstant Constant
hi def link bloodFunction Function
hi def link bloodAttribute PreProc
hi def link bloodNumber Number
hi def link bloodString String
hi def link bloodInterpolation Special
hi def link bloodCharacter Character
hi def link bloodComment Comment
hi def link bloodDocComment SpecialComment
hi def link bloodTodo Todo

let b:current_syntax = "blood"
