;;; typescript-config.el  -*- lexical-binding: nil; -*-

(defun my-typescript-remove-shared-file-rule ()
  ;; The fallback and its autoloads both add a rule that shadows TSX.
  (setq auto-mode-alist
        (delete '("\\.tsx?\\'" . typescript-mode) auto-mode-alist)))

(use-package typescript-mode
  :mode (("\\.ts\\'" . typescript-ts-mode-maybe)
         ("\\.tsx\\'" . tsx-ts-mode-maybe))
  :init (my-typescript-remove-shared-file-rule)
  :config (my-typescript-remove-shared-file-rule))

(provide 'typescript-config)
