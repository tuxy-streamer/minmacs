;;; -*- lexical-binding: t -*-

(package-initialize)
(setq inhibit-startup-message t)

(load-theme 'modus-vivendi)

;; Remove UI Elements
(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)

;; Relative Line 
(global-display-line-numbers-mode)
(custom-set-variables '(display-line-numbers-type 'relative))
(set-fringe-mode 10)

(setq-default fill-column 80)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)
(add-hook 'text-mode-hook #'display-fill-column-indicator-mode)

(setq org-imenu-use-outline-path t)

(add-to-list 'default-frame-alist '(font . "IosevkaTerm Nerd Font-16"))
(with-eval-after-load 'org
(set-face-attribute 'org-document-title nil :height 1.8 :weight 'bold :foreground "#b6a0ff")
(set-face-attribute 'org-level-1 nil :height 1.30 :weight 'bold)
(set-face-attribute 'org-level-2 nil :height 1.15 :weight 'bold)
(set-face-attribute 'org-level-3 nil :height 1.10 :weight 'bold)
(set-face-attribute 'org-level-4 nil :height 1.05 :weight 'bold)
(set-face-attribute 'org-level-5 nil :height 1.0 :weight 'bold)
)

(delete-selection-mode 1)
(global-auto-revert-mode 1)

(setq mouse-drag-copy-region t)

(defun efs/org-babel-tangle-config ()
  (when (and buffer-file-name
             (file-equal-p buffer-file-name
                           (expand-file-name "~/.config/emacs/minmacs.org")))
    (let ((org-confirm-babel-evaluate nil))
      (org-babel-tangle))
    (load-file (expand-file-name "~/.config/emacs/init.el"))))

(add-hook 'org-mode-hook
          (lambda ()
            (add-hook 'after-save-hook #'efs/org-babel-tangle-config nil t)))

(setq org-agenda-files
    (directory-files-recursively
     (expand-file-name "~/Notes") "\\.org\\'"))

(setq org-log-into-drawer "LOGBOOK")

(require 'org-tempo)

(setq org-capture-templates
      '(("t" "Todo" entry
	 (file "~/Notes/todo.org")
	 "* TODO %?\n")))

(setq org-use-tag-inheritance t)
(setq org-auto-align-tags t)
(setq org-tag-alist
      '((:startgroup)
        ("home" . ?H)
        ("college" . ?C)
        ("work" . ?W)
	("market" . ?M)
        (:endgroup)

        (:startgrouptag)
        (:grouptags)
        ("mobile" . ?m)
        ("laptop" . ?l)
        ("keyboard" . ?k)
	
        ("programming" . ?P)
        ("writing" . ?w)
        ("chore" . ?c)
        ("electronics" . ?e)
	("shopping" . ?s)
	("planning" . ?p)
	("email" . ?e)
        (:endgrouptag)))

(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/"))

(use-package vertico :ensure t :init (vertico-mode))
(use-package savehist :ensure nil :init (savehist-mode))
(use-package orderless
:ensure t
:custom
(completion-styles '(orderless basic))
(completion-category-defaults nil)
(completion-category-overrides
 '((file (styles basic partial-completion))))
(orderless-matching-styles
 '(orderless-flex orderless-literal orderless-regexp)))
(use-package marginalia
:ensure t
:init
(marginalia-mode 1))
(use-package diminish :ensure t)
(use-package org-contrib :ensure t)
(use-package toc-org :ensure t :hook (org-mode . toc-org-mode))
(use-package org-modern
:ensure t
:custom
(org-modern-fold-stars
 '(("◉" . "○")
   ("✸" . "✿")
   ("◆" . "◇")
   ("●" . "○")))
:config
(set-face-attribute 'org-modern-symbol nil
                    :family "IosevkaTerm Nerd Font-16")
(add-hook 'org-mode-hook #'org-modern-mode))
(use-package org-roam
:ensure t
:custom
(org-roam-directory (file-truename "~/Notes"))
:bind (("C-c n l" . org-roam-buffer-toggle)
       ("C-c n f" . org-roam-node-find)
       ("C-c n g" . org-roam-graph)
       ("C-c n i" . org-roam-node-insert)
       ("C-c n c" . org-roam-capture)
       ("C-c n j" . org-roam-dailies-capture-today))
:config
(org-roam-db-autosync-moden)
;; If using org-roam-protocol
(require 'org-roam-protocol))
(use-package corfu :ensure t :init (global-corfu-mode))
(use-package magit :ensure t)

(setq eglot-semantic-token-modifiers nil)
(use-package eglot
  :ensure t
  :hook (eglot-managed-mode . eglot-inlay-hints-mode))
(with-eval-after-load 'eglot
  (add-to-list 'eglot-ignored-server-capabilities :semanticTokensProvider))
