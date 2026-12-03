;;; markdown-config.el  -*- lexical-binding: nil; -*-

(use-package markdown-mode
  :mode "\\.md\\'"
  :config
  (custom-set-variables
   '(markdown-command "rdiscount")))

(provide 'markdown-config)
