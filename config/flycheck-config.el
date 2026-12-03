;;; flycheck-config.el  -*- lexical-binding: nil; -*-

(use-package flycheck
  :diminish flycheck-mode
  :hook (prog-mode . flycheck-mode)

  :config
  (advice-add 'flycheck-eslint-config-exists-p :override (lambda() t))
  (add-hook 'emacs-lisp-mode-hook
            (lambda () (add-to-list 'flycheck-disabled-checkers 'emacs-lisp-checkdoc))))

(provide 'flycheck-config)
