;;; clojure-config.el  -*- lexical-binding: nil; -*-

(use-package paredit
  :commands paredit-mode
  :diminish paredit-mode)

(use-package cider
  :defer t)

(use-package clojure-mode
  :mode "\\.clj[cs]?\\'"
  :diminish clojure-mode
  :config
  (add-hook
   'clojure-mode-hook
   (lambda ()
     (paredit-mode))))

(provide 'clojure-config)
