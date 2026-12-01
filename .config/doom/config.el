;; (setq doom-theme '(doom-gruvbox doom-one-light))   ; (DARK . LIGHT)
(setq doom-theme '(gruber-darker doom-one-light))   ; (DARK . LIGHT)
;; (setq doom-theme '(doom-monokai-classic doom-one-light))   ; (DARK . LIGHT)

(setq doom-font (font-spec :family "Dejavu Sans Mono" :size 18))

(setq display-line-numbers-type 'relative)

(setq org-directory "~/Documents/org/")

(setq ghostel-shell "/usr/bin/fish")

(setq scroll-margin 15
      scroll-conservatively 101
      scroll-preserve-screen-position t)

;; ruler >======================================================> this one ---->
(setq-default display-fill-column-indicator-column 80)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)

;; LSP
(after! eglot
  (add-hook 'eglot-managed-mode-hook
            (lambda ()
              (when (fboundp 'eglot-inlay-hints-mode)
                (eglot-inlay-hints-mode -1)))))
