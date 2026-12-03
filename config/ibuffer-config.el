;;; ibuffer-config.el  -*- lexical-binding: nil; -*-

(require 'ibuffer)

(global-set-key (kbd "C-x C-b") 'ibuffer)
(autoload 'ibuffer "ibuffer" "List buffers." t)

(provide 'ibuffer-config)
