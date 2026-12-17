;;; yaml-config.el  -*- lexical-binding: nil; -*-

(use-package yaml-mode
  :mode ("\\.yaml\\'" "\\.yml\\'")
  :config
  (add-hook 'yaml-mode-hook
            (lambda ()
              (define-key yaml-mode-map "\C-m" 'newline-and-indent))))

(with-eval-after-load 'yaml-ts-mode
  (keymap-set yaml-ts-mode-map "RET" #'newline-and-indent))

(provide 'yaml-config)
