;;; elixir-config.el  -*- lexical-binding: nil; -*-

(use-package elixir-mode
  :mode "\\.exs?\\'"
  :init
  (use-package exunit
    :defer t)

  :config
  (defun my-elixir-mode-hook ()
    (add-hook 'before-save-hook 'elixir-format nil t))
  (add-hook 'elixir-mode-hook 'my-elixir-mode-hook))

(provide 'elixir-config)
