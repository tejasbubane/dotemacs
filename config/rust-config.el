(use-package rustic
  :mode "\\.rs\\'"
  :config
  (push 'rustic-clippy flycheck-checkers) ;; see clippy errors in flycheck
  (add-to-list 'ac-modes 'rustic-mode) ;; enable autocomplete mode
)

(provide 'rust-config)
