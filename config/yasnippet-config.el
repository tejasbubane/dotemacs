;;; yasnippet-config.el  -*- lexical-binding: nil; -*-

(use-package yasnippet
  :config
  (setq yas-snippet-dirs (list (concat user-emacs-directory (convert-standard-filename "snippets/"))))
  (yas-global-mode 1))

(provide 'yasnippet-config)
