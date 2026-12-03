;;; smartparens-config.el  -*- lexical-binding: nil; -*-

(use-package smartparens
  :diminish smartparens-mode
  :hook ((js-mode . smartparens-mode)
         (ruby-mode . smartparens-mode)
         (emacs-lisp-mode . smartparens-mode)
         (scheme-mode . smartparens-mode)))

(provide 'smartparens-config)
