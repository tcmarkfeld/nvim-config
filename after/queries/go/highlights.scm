; extends

; Keep gopls namespace tokens from splitting quoted import paths.
((import_spec path: (_) @string)
  (#set! priority 130))
