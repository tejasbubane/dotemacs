;;; smartparens-config.el  -*- lexical-binding: nil; -*-

(use-package smartparens
  :hook ((js-mode . smartparens-mode)
         (js-ts-mode . smartparens-mode)
         (ruby-mode . smartparens-mode)
         (ruby-ts-mode . smartparens-mode)
         (emacs-lisp-mode . smartparens-mode)
         (scheme-mode . smartparens-mode)))

(provide 'smartparens-config)
