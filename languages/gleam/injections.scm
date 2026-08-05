((comment) @content
  (#set! "language" "comment"))

((statement_comment) @content
  (#set! "language" "comment"))

((module_comment) @content
  (#set! "language" "comment"))

; Strings tagged with a `// css` comment
((comment) @_tag
  .
  (constant value: (string (quoted_content) @content))
  (#match? @_tag "^// *css *$")
  (#set! "language" "css"))
