;;; smartparens-setup.el  -*- lexical-binding: nil; -*-

(use-package smartparens
  :demand t
  :hook ((js-mode . smartparens-mode)
         (js-ts-mode . smartparens-mode)
         (ruby-mode . smartparens-mode)
         (ruby-ts-mode . smartparens-mode)
         (emacs-lisp-mode . smartparens-mode)
         (scheme-mode . smartparens-mode))
  :config
  (require 'smartparens-config))

(provide 'smartparens-setup)
