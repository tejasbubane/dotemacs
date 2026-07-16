(use-package rustic
  :mode "\\.rs\\'"
  :config
  (push 'rustic-clippy flycheck-checkers) ;; see clippy errors in flycheck
)

(provide 'rust-config)
