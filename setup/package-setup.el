;;; package-setup.el  -*- lexical-binding: nil; -*-

(require 'package)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(setopt package-retention-policy t)
(setq byte-compile-warnings '(cl-functions))
(package-initialize)

(require 'use-package)
(setq use-package-always-ensure t)

(provide 'package-setup)
