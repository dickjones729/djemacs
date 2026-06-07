;;; -*- lexical-binding: t; -*-

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq frame-resize-pixelwise t
    frame-inhibit-implied-resize 'force
    frame-title-format '("%b")
    ring-bell-function 'ignore
    use-dialog-box t ; only for mouse events, which I seldom use
    use-file-dialog nil
    use-short-answers t
    inhibit-splash-screen t
    inhibit-startup-screen t
    inhibit-x-resources t
    inhibit-startup-echo-area-message user-login-name ; read the docstring
    inhibit-startup-buffer-menu t)

(setq initial-scratch-message nil)
(setq auto-save-default nil)
(setq blink-cursor-mode nil)
(setq column-number-mode t)
(setq create-lockfiles nil)
(setq make-backup-files nil)
(setq show-paren-mode t)
(setq ring-bell-function 'ignore)
