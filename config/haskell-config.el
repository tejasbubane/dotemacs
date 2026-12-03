;;; haskell-config.el  -*- lexical-binding: nil; -*-

(use-package haskell-mode
  :mode "\\.l?hs\\'"
  :config
  (add-hook 'haskell-mode-hook 'fira-code-mode))

(provide 'haskell-config)
