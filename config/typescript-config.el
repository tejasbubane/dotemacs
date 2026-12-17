;;; typescript-config.el  -*- lexical-binding: nil; -*-

(use-package typescript-mode
  :mode (("\\.ts\\'" . typescript-ts-mode-maybe)
         ("\\.tsx\\'" . tsx-ts-mode-maybe)))

(provide 'typescript-config)
