;;; rg-config.el  -*- lexical-binding: nil; -*-

(use-package rg
  :config
  (rg-enable-default-bindings (kbd "M-s"))
  (setq rg-group-result t))

(provide 'rg-config)
