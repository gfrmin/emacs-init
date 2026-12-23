;;; custom.el --- Emacs Customize settings  -*- lexical-binding: t; -*-

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(column-number-mode t)
 '(display-time-mode t)
 '(global-auto-revert-mode t)
 '(global-undo-tree-mode t)
 '(ignored-local-variable-values
   '((eval add-hook 'before-save-hook
           (lambda nil (eglot-format-buffer)
             (when
                 (member major-mode
                         '(js-mode js-ts-mode typescript-mode
                                   typescript-ts-mode tsx-ts-mode))
               (eglot-code-actions (point-min) (point-max)
                                   "source.organizeImports.biome" t))))
     (eglot-server-programs
      ((html-mode css-mode css-ts-mode
                  (js-mode :language-id "javascript")
                  (js-ts-mode :language-id "javascript")
                  (typescript-mode :language-id "typescript")
                  (typescript-ts-mode :language-id "typescript")
                  (tsx-ts-mode :language-id "typescriptreact")
                  js-json-mode json-mode json-ts-mode jsonc-mode)
       "biome" "lsp-proxy"))))
 '(org-archive-location "~/Sync/notes/archive.org::")
 '(package-selected-packages nil)
 '(package-vc-selected-packages
   '((claude-code :url "https://github.com/stevemolitor/claude-code.el")))
 '(safe-local-variable-values
   '((eval and buffer-file-name
           (not (eq major-mode 'package-recipe-mode))
           (or (require 'package-recipe-mode nil t)
               (let ((load-path (cons "../package-build" load-path)))
                 (require 'package-recipe-mode nil t)))
           (package-recipe-mode))))
 '(scheme-program-name "guile")
 '(slime-net-coding-system 'utf-8-unix))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "Liberation Mono" :foundry "1ASC" :slant normal :weight regular :height 161 :width normal)))))
