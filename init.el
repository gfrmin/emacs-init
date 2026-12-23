;;; init.el --- Emacs configuration -*- lexical-binding: t -*-

;;; Startup Performance ================================================

;; Restore GC threshold after startup
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1)))

;; Report startup time
(add-hook 'emacs-startup-hook
          (lambda ()
            (message "Emacs ready in %s with %d garbage collections."
                     (format "%.2f seconds"
                             (float-time
                              (time-subtract after-init-time before-init-time)))
                     gcs-done)))


;;; Package Management =================================================

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/nongnu/") t)
(package-initialize)

;; Refresh package contents if archive is missing or stale (>7 days)
(defun my/package-archive-stale-p ()
  "Return t if package archive is missing or older than 7 days."
  (let ((archive-file (expand-file-name "archives/melpa/archive-contents"
                                         package-user-dir)))
    (or (not (file-exists-p archive-file))
        (> (float-time (time-subtract (current-time)
                                       (file-attribute-modification-time
                                        (file-attributes archive-file))))
           (* 7 24 60 60)))))  ; 7 days in seconds

(when (my/package-archive-stale-p)
  (package-refresh-contents))

;; Bootstrap use-package
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(eval-when-compile
  (require 'use-package))

(setq use-package-always-ensure t
      use-package-always-defer t)  ; Lazy load by default


;;; Look and Feel ======================================================

(add-to-list 'default-frame-alist '(fullscreen . maximized))

(use-package emacs
  :ensure nil
  :demand t
  :config
  (when (display-graphic-p)
    (tool-bar-mode -1)
    (scroll-bar-mode -1))
  (setq inhibit-startup-screen t
        use-short-answers t
        confirm-kill-emacs 'y-or-n-p)
  (column-number-mode 1)
  (context-menu-mode 1))

;; Dark theme
(with-eval-after-load 'wombat-theme
  (set-face-background 'default "#111")
  (set-face-background 'cursor "#c96")
  (set-face-foreground 'font-lock-comment-face "#fc0")
  (set-face-background 'isearch "#ff0")
  (set-face-foreground 'isearch "#000")
  (set-face-background 'lazy-highlight "#990")
  (set-face-foreground 'lazy-highlight "#000"))
(load-theme 'wombat t)


;;; Quality of Life (Built-in) =========================================

(use-package emacs
  :ensure nil
  :demand t
  :hook ((prog-mode conf-mode text-mode) . display-line-numbers-mode)
  :config
  ;; Paren matching
  (setq show-paren-delay 0)
  (show-paren-mode 1)

  ;; Minibuffer completion
  (fido-vertical-mode 1)

  ;; Modern conveniences
  (electric-pair-mode 1)
  (delete-selection-mode 1)
  (repeat-mode 1)
  (pixel-scroll-precision-mode 1)

  ;; Scrolling
  (setq scroll-margin 3
        scroll-conservatively 101
        scroll-preserve-screen-position t))

(use-package recentf
  :ensure nil
  :demand t
  :bind ("C-x C-r" . recentf-open-files)
  :config
  (setq recentf-max-saved-items 100)
  (recentf-mode 1))

(use-package saveplace
  :ensure nil
  :demand t
  :config
  (save-place-mode 1))

(use-package savehist
  :ensure nil
  :demand t
  :config
  (savehist-mode 1))

(use-package autorevert
  :ensure nil
  :demand t
  :config
  (setq global-auto-revert-non-file-buffers t)
  (global-auto-revert-mode 1))

(use-package winner
  :ensure nil
  :demand t
  :config
  (winner-mode 1))

(use-package windmove
  :ensure nil
  :demand t
  :config
  (windmove-default-keybindings))

(use-package ibuffer
  :ensure nil
  :bind ("C-x C-b" . ibuffer))

(use-package dired
  :ensure nil
  :config
  (setq dired-listing-switches "-alh"
        dired-dwim-target t))


;;; Whitespace =========================================================

(dolist (hook '(prog-mode-hook conf-mode-hook text-mode-hook))
  (add-hook hook (lambda () (setq show-trailing-whitespace t))))

(setq-default indicate-empty-lines t
              indicate-buffer-boundaries 'left
              indent-tabs-mode nil
              tab-width 4)

(setq require-final-newline t
      sentence-end-double-space nil
      c-basic-offset 4
      js-indent-level 2
      css-indent-offset 2)


;;; Clean Working Directories ==========================================

(make-directory "~/.tmp/emacs/auto-save/" t)
(setq auto-save-file-name-transforms '((".*" "~/.tmp/emacs/auto-save/" t))
      backup-directory-alist '(("." . "~/.tmp/emacs/backup/"))
      backup-by-copying t
      create-lockfiles nil)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file t)


;;; Programming ========================================================

(use-package eglot
  :ensure nil
  :hook ((python-mode python-ts-mode) . eglot-ensure)
  :config
  (setq eglot-autoshutdown t))

(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :bind (:map flymake-mode-map
              ("M-n" . flymake-goto-next-error)
              ("M-p" . flymake-goto-prev-error)))

(use-package treesit-auto
  :demand t
  :config
  (setq treesit-auto-install 'prompt)
  (global-treesit-auto-mode))

(use-package eldoc
  :ensure nil
  :config
  (setq eldoc-echo-area-use-multiline-p nil))


;;; Lisp ===============================================================

(setq inferior-lisp-program "/usr/bin/sbcl")


;;; Third-Party Packages ===============================================

(use-package magit
  :bind ("C-x g" . magit-status))

(use-package which-key
  :demand t
  :config
  (which-key-mode 1))

(use-package corfu
  :demand t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  :config
  (global-corfu-mode 1))

(use-package vertico
  :demand t
  :config
  (vertico-mode 1))

(use-package orderless
  :demand t
  :custom
  (completion-styles '(orderless basic)))

(use-package marginalia
  :demand t
  :config
  (marginalia-mode 1))

(use-package consult
  :bind (("C-s" . consult-line)
         ("C-x b" . consult-buffer)
         ("M-g g" . consult-goto-line)
         ("M-g M-g" . consult-goto-line)
         ("M-s r" . consult-ripgrep)))

(use-package undo-fu
  :demand t
  :config
  (global-set-key (kbd "C-/") 'undo-fu-only-undo)
  (global-set-key (kbd "C-?") 'undo-fu-only-redo))

(use-package undo-fu-session
  :demand t
  :config
  (setq undo-fu-session-directory "~/.tmp/emacs/undo-fu-session/")
  (global-undo-fu-session-mode 1))

(use-package vundo
  :bind ("C-x u" . vundo)
  :config
  (setq vundo-glyph-alist vundo-unicode-symbols))


;;; Claude Code Integration ============================================

(use-package inheritenv
  :vc (:url "https://github.com/purcell/inheritenv" :rev :newest))

(use-package eat
  :ensure t)

(use-package claude-code
  :vc (:url "https://github.com/stevemolitor/claude-code.el" :rev :newest)
  :bind-keymap ("C-c c" . claude-code-command-map)
  :config
  (claude-code-mode))


;;; Org Mode ===========================================================

(use-package org
  :ensure nil
  :bind (("C-c o l" . org-store-link)
         ("C-c o a" . org-agenda)
         ("C-c o c" . org-capture))
  :custom
  (org-directory "~/Sync/notes")
  (org-default-notes-file (file-name-concat org-directory "inbox.org"))
  (org-agenda-files '("~/Sync/notes"))
  (org-capture-templates
   '(("i" "Inbox" entry (file "~/Sync/notes/inbox.org")
      "* %^{Brief Description}\n%?")
     ("t" "Task" entry (file+headline "~/Sync/notes/tasks.org" "Tasks")
      "* TODO %?\n  %U\n  %a")
     ("j" "Journal" entry (file+datetree "~/Sync/notes/journal.org")
      "* %U %?\n")))
  (org-todo-keywords
   '((sequence "TODO(t)" "NEXT(n)" "WAITING(w@/!)" "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@/!)")))
  (org-todo-keyword-faces
   '(("TODO" :foreground "red" :weight bold)
     ("NEXT" :foreground "blue" :weight bold)
     ("WAITING" :foreground "orange" :weight bold)
     ("HOLD" :foreground "magenta" :weight bold)
     ("DONE" :foreground "forest green" :weight bold)
     ("CANCELLED" :foreground "forest green" :weight bold))))


;;; Custom Commands ====================================================

(defun show-current-time ()
  "Show current time."
  (interactive)
  (message (current-time-string)))

(global-set-key (kbd "C-c t") 'show-current-time)
(global-set-key (kbd "C-c d") 'delete-trailing-whitespace)


;;; Emacs Server =======================================================

(use-package server
  :ensure nil
  :demand t
  :config
  (unless (server-running-p)
    (server-start)))


;;; The End ============================================================

(provide 'init)

;;; init.el ends here
