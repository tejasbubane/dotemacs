;;; rust-config.el  -*- lexical-binding: nil; -*-

(use-package rustic
  :mode ("\\.rs\\'" . rustic-mode)
  :config
  (with-eval-after-load 'flycheck
    (add-to-list 'flycheck-checkers 'rustic-clippy)))

(provide 'rust-config)
