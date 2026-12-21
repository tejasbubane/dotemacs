;;; js2-config.el  -*- lexical-binding: nil; -*-

(use-package prettier-js
  :commands prettier-js-mode)

(defun my-javascript-editing-setup ()
  (setq-local flycheck-disabled-checkers
              (append '(javascript-jshint jsxhint-checker json-jsonlint)
                      flycheck-disabled-checkers))
  (when-let* ((project (locate-dominating-file default-directory "node_modules/.bin"))
              (bin (file-name-concat project "node_modules" ".bin")))
    (setq-local exec-path (cons bin (remove bin exec-path))))
  (prettier-js-mode 1))

(use-package js2-mode
  :mode "\\.js\\'"
  :hook (js2-mode . my-javascript-editing-setup)
  :config
  (setq-default js2-basic-offset 2
                js2-ignored-warnings
                '("msg.no.side.effects" "msg.missing.semi" "msg.no.return.value"
                  "msg.anon.no.return.value" "msg.extra.trailing.comma")))

(defun my-js-ts-mode-setup ()
  (setq-local js-indent-level 2)
  (my-javascript-editing-setup))

(add-hook 'js-ts-mode-hook #'my-js-ts-mode-setup)

(provide 'js2-config)
