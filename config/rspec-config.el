;;; rspec-config.el  -*- lexical-binding: nil; -*-

(use-package rspec-mode
  :defer t
  :config
  :hook (rspec-mode . display-line-numbers-mode))

(provide 'rspec-config)
