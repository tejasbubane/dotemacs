(use-package elixir-mode
  :mode "\\.exs?\\'"
  :init
  (use-package exunit
    :defer t)

  :config
  (defun my-elixir-mode-hook()
    (add-hook 'before-save-hook 'elixir-format nil t)
    (fira-code-mode))
  (add-hook 'elixir-mode-hook 'my-elixir-mode-hook))

(provide 'elixir-config)
