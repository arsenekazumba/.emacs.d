;; -*- lexical-binding: t; -*-

(setopt use-short-answers t)

(setq backward-delete-char-untabify-method 'hungry)

(setq custom-file (concat user-emacs-directory "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(unless (file-exists-p (expand-file-name "archives/melpa/archive-contents" package-user-dir))
  (package-refresh-contents))

(global-display-line-numbers-mode t)
(setq-default tab-width 4)

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

(global-auto-revert-mode 1)

(use-package ef-themes
    :ensure t
    :init
    ;; This makes the Modus commands listed below consider only the Ef
    ;; themes.  For an alternative that includes Modus and all
    ;; derivative themes (like Ef), enable the
    ;; `modus-themes-include-derivatives-mode' instead.  The manual of
    ;; the Ef themes has a section that explains all the possibilities:
    ;;
    ;; - Evaluate `(info "(ef-themes) Working with other Modus themes or taking over Modus")'
    ;; - Visit <https://protesilaos.com/emacs/ef-themes#h:6585235a-5219-4f78-9dd5-6a64d87d1b6e>
    (ef-themes-take-over-modus-themes-mode 1)
    :bind
    (("<f5>" . modus-themes-rotate)
     ("C-<f5>" . modus-themes-select)
     ("M-<f5>" . modus-themes-load-random))
    :config
    ;; All customisations here.
    (setq modus-themes-mixed-fonts t)
    (setq modus-themes-italic-constructs t)

    ;; Finally, load your theme of choice (or a random one with
    ;; `modus-themes-load-random', `modus-themes-load-random-dark',
    ;; `modus-themes-load-random-light').
    (modus-themes-load-theme 'ef-summer))

(add-to-list 'org-structure-template-alist '("el" . "src emacs-lisp"))

(setq org-confirm-babel-evaluate nil)

(use-package denote
  :ensure t
  :custom
  (denote-directory "~/Notes/"))

(use-package projectile
  :ensure t
  :demand t
  :config (projectile-mode)
  :bind (:map projectile-mode-map
              ("C-c p" . projectile-command-map)))

(use-package magit
  :ensure t)

(use-package which-key
  :ensure t
  :config (which-key-mode))

(setq dabbrev-case-replace nil)

(use-package vertico
  :ensure t
  :custom
  (vertico-cycle t)
  (vertico-resize t)
  :config
  (vertico-mode t))

(use-package marginalia
  :ensure t
  :config
  (marginalia-mode t))

(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  :init
  (global-corfu-mode)
  (corfu-popupinfo-mode))

(use-package cape
  :ensure t
  :bind ("C-c e" . cape-prefix-map)
  :init
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-keyword)
  (add-hook 'completion-at-point-functions #'cape-elisp-block))

(use-package ansible
  :ensure t)

(use-package ess
  :ensure t
  :mode (("\\.R\\'" . ess-r-mode)
         ("\\.r\\'" . ess-r-mode)))

(use-package eglot
  :ensure nil
  :hook ((java-mode . eglot-ensure)
         (java-ts-mode . eglot-ensure)
         (python-mode . eglot-ensure)
         (python-ts-mode . eglot-ensure)
         (go-mode . eglot-ensure)
         (go-ts-mode . eglot-ensure)
         (ess-r-mode . eglot-ensure)
         (yaml-mode . eglot-ensure)
         (yaml-ts-mode . eglot-ensure)
         (js-mode . eglot-ensure)
         (js-ts-mode . eglot-ensure)
         (typescript-mode . eglot-ensure)
         (typescript-ts-mode . eglot-ensure)
         (tsx-ts-mode . eglot-ensure)))

(use-package agent-shell
  :ensure t
  :custom
  ;; WSL: logind refuses the D-Bus sleep inhibitor (needs polkit auth),
  ;; and Windows handles sleep anyway, so don't try.
  (agent-shell-inhibit-system-sleep nil)
  :config
  (setq agent-shell-mcp-servers
        '(((name . "red-hat-documentation")
           (type . "http")
           (url . "https://docs-mcp.api.redhat.com/mcp")
           (headers . ()))))
  :bind
  (("C-c c" . agent-shell)))

(use-package copilot
  :ensure t
  :init
  (add-hook 'prog-mode-hook 'copilot-mode))
