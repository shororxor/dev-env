; Aerial symbols for the tree-sitter-scheme grammar.
; The scheme grammar is very generic (everything is a `list`), so symbols are
; recognised by matching the head symbol of a top-level list.

; Function definition: (define (name args...) body...)
(list
  .
  (symbol) @_head
  .
  (list
    .
    (symbol) @name)
  (#eq? @_head "define")
  (#set! "kind" "Function")) @symbol

; Variable definition: (define name value)
(list
  .
  (symbol) @_head
  .
  (symbol) @name
  (#eq? @_head "define")
  (#set! "kind" "Variable")) @symbol

; Syntax definitions / macros
(list
  .
  (symbol) @_head
  .
  (symbol) @name
  (#any-of? @_head "define-syntax" "define-syntax-rule" "define-values")
  (#set! "kind" "Function")) @symbol

; Record types: (define-record-type name ...)
(list
  .
  (symbol) @_head
  .
  (symbol) @name
  (#eq? @_head "define-record-type")
  (#set! "kind" "Struct")) @symbol

; R6RS library: (library (name) ...)
(list
  .
  (symbol) @_head
  .
  (list
    .
    (symbol) @name)
  (#eq? @_head "library")
  (#set! "kind" "Module")) @symbol
