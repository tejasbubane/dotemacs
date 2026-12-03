;;; typescript-config.el  -*- lexical-binding: nil; -*-

(use-package typescript-ts-mode
  :ensure nil
  :mode (("\\.ts\\'" . typescript-ts-mode)
         ("\\.tsx\\'" . tsx-ts-mode)))
;; TODO: Configure compile & autocomplete

(provide 'typescript-config)
