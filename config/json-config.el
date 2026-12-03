;;; json-config.el  -*- lexical-binding: nil; -*-

(use-package json-mode
  :mode "\\.json\\'"
  :config
  (defun my-json-mode-hook()
    (make-local-variable 'js-indent-level)
    (setq js-indent-level 2))
  (add-hook 'json-mode-hook 'my-json-mode-hook))

(provide 'json-config)
