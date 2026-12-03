;;; treesit-fold-config.el  -*- lexical-binding: nil; -*-

(use-package treesit-fold
  :hook (prog-mode . treesit-fold-mode)
  :bind (("C-c f f" . treesit-fold-close)
         ("C-c f o" . treesit-fold-open))
  :config
  (setq treesit-fold-line-count-show t)  ; Show line count in folded regions
  (setq treesit-fold-line-count-format " <%d lines> "))

(provide 'treesit-fold-config)
