;;; org-config.el  -*- lexical-binding: nil; -*-

(use-package org
  :ensure nil
  :mode ("\\.org\\'" . org-mode))

;; Use org-bullets for pretty bullets in org buffers
(use-package org-bullets
  :hook (org-mode . org-bullets-mode))

(provide 'org-config)
