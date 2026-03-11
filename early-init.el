;;; early-init.el --- Early initialization -*- lexical-binding: t -*-

;; Increase GC threshold during startup (restore later)
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

;; Prevent package.el loading packages before init.el
(setq package-enable-at-startup nil)

;; Prevent UI flickering
(setq frame-inhibit-implied-resize t)

;; Disable native-comp warnings popup
(setq native-comp-async-report-warnings-errors 'silent)

;;; early-init.el ends here
