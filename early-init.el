;;; early-init.el --- Early startup configuration -*- lexical-binding: t; -*-

;; package.el is initialized explicitly in setup/package-setup.el.
(setq package-enable-at-startup nil)

;; Reduce GC work during startup, then restore a reasonable threshold.
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 64 1024 1024)
                  gc-cons-percentage 0.1)))

;;; early-init.el ends here
