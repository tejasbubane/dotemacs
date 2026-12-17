;;; window-setup.el  -*- lexical-binding: nil; -*-

;; Disable all unnecessary modes and enable all the cool stuff

(setq inhibit-startup-screen t) ; don't show the startup screen

(setopt mode-line-collapse-minor-modes
        '(anzu-mode auto-revert-mode editorconfig-mode flycheck-mode
          git-gutter-mode global-whitespace-mode isearch-mode paredit-mode
          projectile-mode projectile-rails-mode rainbow-mode smartparens-mode
          subword-mode super-save-mode whitespace-mode yas-minor-mode))

(dolist (mode
         '(tool-bar-mode              ; No toolbars, more room for text.
           scroll-bar-mode            ; No scroll bars either.
           blink-cursor-mode          ; The blinking cursor gets old.
	   menu-bar-mode))
  (funcall mode 0))

(dolist (mode
         '(column-number-mode         ; Show column number in mode line.
           delete-selection-mode      ; Replace selected text.
           recentf-mode               ; Recently opened files.
           show-paren-mode            ; Highlight matching parentheses.
           global-auto-revert-mode))
  (funcall mode 1))

(toggle-frame-maximized)

(provide 'window-setup)
