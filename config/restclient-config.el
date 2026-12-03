;;; restclient-config.el  -*- lexical-binding: nil; -*-

(use-package restclient
  :mode "\\.http\\'"

  :config
  (setq tab-width 2)
  (setq standard-indent 2))

(provide 'restclient-config)
