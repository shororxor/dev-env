; Aerial symbols for the tree-sitter-ocaml grammar.

; Functions with parameters: let f x y = ...
(value_definition
  (let_binding
    pattern: (value_name) @name
    (parameter)) @symbol
  (#set! "kind" "Function"))

; Functions defined as a fun/function value: let f = fun x -> ...
; (listed before the plain-value rule so it wins for the same node)
(value_definition
  (let_binding
    pattern: (value_name) @name
    body: [(fun_expression) (function_expression)]) @symbol
  (#set! "kind" "Function"))

; Plain values: let x = ...
(value_definition
  (let_binding
    pattern: (value_name) @name
    .
    body: (_)) @symbol
  (#set! "kind" "Variable"))

(type_definition
  (type_binding
    name: (type_constructor) @name) @symbol
  (#set! "kind" "Class"))

(module_definition
  (module_binding
    (module_name) @name) @symbol
  (#set! "kind" "Module"))

(module_type_definition
  (module_type_name) @name
  (#set! "kind" "Interface")) @symbol

(exception_definition
  (constructor_declaration
    (constructor_name) @name)
  (#set! "kind" "Class")) @symbol

(class_definition
  (class_binding
    (class_name) @name) @symbol
  (#set! "kind" "Class"))

(class_type_definition
  (class_type_binding
    (class_type_name) @name) @symbol
  (#set! "kind" "Interface"))

(value_specification
  (value_name) @name
  (#set! "kind" "Variable")) @symbol

(external
  (value_name) @name
  (#set! "kind" "Function")) @symbol

(method_definition
  (method_name) @name
  (#set! "kind" "Method")) @symbol

(method_specification
  (method_name) @name
  (#set! "kind" "Method")) @symbol

(instance_variable_definition
  (instance_variable_name) @name
  (#set! "kind" "Field")) @symbol
