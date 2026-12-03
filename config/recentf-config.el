;;; recentf-config.el  -*- lexical-binding: nil; -*-

;; recentf-mode is built-in
(require 'recentf)
(recentf-mode 1)
(setq recentf-max-menu-items 25)
(global-set-key "\C-x\ \C-r" 'recentf-open-files)

(provide 'recentf-config)
