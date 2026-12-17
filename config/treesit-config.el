;;; treesit-config.el --- Tree-sitter mode selection -*- lexical-binding: t; -*-

(require 'treesit)

(setopt treesit-auto-install-grammar 'ask)

(defun my-treesit-select-mode (language ts-mode fallback-mode)
  "Use TS-MODE for LANGUAGE when its grammar is ready, or FALLBACK-MODE."
  ;; Loading the mode also registers its grammar source with Emacs.
  (autoload-do-load (symbol-function ts-mode) ts-mode)
  (funcall
   (if (and (or (not (eq language 'bash))
                (member (file-name-base (sh--guess-shell)) '("bash" "sh")))
            (treesit-ensure-installed language)
            (treesit-ready-p language t))
       ts-mode
     fallback-mode)))

(when (treesit-available-p)
  (setopt treesit-enabled-modes
          '(bash-ts-mode dockerfile-ts-mode js-ts-mode json-ts-mode
            python-ts-mode ruby-ts-mode toml-ts-mode tsx-ts-mode
            typescript-ts-mode yaml-ts-mode))

  ;; Wrap the built-in remaps so declining a download still gives a usable
  ;; buffer. Include the third-party modes used by our file associations.
  (dolist (entry '((bash bash-ts-mode sh-mode sh-mode)
                   (dockerfile dockerfile-ts-mode dockerfile-mode dockerfile-mode dockerfile-ts-mode-maybe)
                   (javascript js-ts-mode js2-mode js2-mode javascript-mode js-mode)
                   (json json-ts-mode json-mode json-mode js-json-mode)
                   (python python-ts-mode python-mode python-mode)
                   (ruby ruby-ts-mode ruby-mode ruby-mode)
                   (toml toml-ts-mode conf-toml-mode conf-toml-mode)
                   (tsx tsx-ts-mode typescript-mode tsx-mode tsx-ts-mode-maybe)
                   (typescript typescript-ts-mode typescript-mode typescript-mode typescript-ts-mode-maybe)
                   (yaml yaml-ts-mode yaml-mode yaml-mode yaml-ts-mode-maybe)))
    (pcase-let ((`(,language ,ts-mode ,fallback-mode . ,source-modes) entry))
      (let ((select-mode (apply-partially #'my-treesit-select-mode
                                         language ts-mode fallback-mode)))
        (dolist (mode source-modes)
          (setf (alist-get mode major-mode-remap-alist) select-mode))))))

(unless (treesit-available-p)
  (setf (alist-get 'typescript-ts-mode-maybe major-mode-remap-alist) #'typescript-mode
        (alist-get 'tsx-ts-mode-maybe major-mode-remap-alist) #'typescript-mode))

(provide 'treesit-config)
