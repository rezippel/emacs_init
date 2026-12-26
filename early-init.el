;;; early-init.el --- Early startup settings -*- lexical-binding: t; -*-

;; Temporarily raise the GC threshold during startup for faster cold starts,
;; then restore a comfortable interactive threshold afterward.
(setq gc-cons-threshold (* 64 1024 1024)
      gc-cons-percentage 0.6)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1)))

;; Ensure Homebrew binaries (e.g. gpg, emacs, git) are on PATH/exec-path before
;; package.el initializes and verifies signatures in GUI Emacs on macOS.
(when (and (eq system-type 'darwin)
           (file-directory-p "/opt/homebrew/bin"))
  (add-to-list 'exec-path "/opt/homebrew/bin")
  (setenv "PATH" (concat "/opt/homebrew/bin:" (getenv "PATH"))))

;; (add-to-list 'default-frame-alist '(undecorated . t))

;; (add-to-list 'default-frame-alist '(undecorated-round . t))

;; So we can detect this file has been loaded.
(provide 'early-init)
