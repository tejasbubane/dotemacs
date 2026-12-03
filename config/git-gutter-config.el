;;; git-gutter-config.el  -*- lexical-binding: nil; -*-

(use-package git-gutter-fringe
  :diminish git-gutter-mode
  :hook ((prog-mode . git-gutter-mode)
         (text-mode . git-gutter-mode)))

(provide 'git-gutter-config)
