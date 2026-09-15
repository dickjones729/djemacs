;;; -*- lexical-binding: t; -*-

(setq global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)

;;;; Packages
(setq package-vc-register-as-project nil) ; Emacs 30

(add-hook 'package-menu-mode-hook #'hl-line-mode)

;; Also read: <https://protesilaos.com/codelog/2022-05-13-emacs-elpa-devel/>
(setq package-archives
      '(("gnu-elpa" . "https://elpa.gnu.org/packages/")
        ("gnu-elpa-devel" . "https://elpa.gnu.org/devel/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))

;; Highest number gets priority (what is not mentioned has priority 0)
(setq package-archive-priorities
      '(("gnu-elpa" . 3)
        ("melpa" . 2)
        ("nongnu" . 1)))

;; Highlight the line the cursor is on
(global-hl-line-mode 1)

;;(let ((mono-spaced-font "Monospace")
(let ((mono-spaced-font "Mononoki Nerd Font")
      (proportionately-spaced-font "Sans"))
  (set-face-attribute 'default nil :family mono-spaced-font :height 120)
  (set-face-attribute 'fixed-pitch nil :family mono-spaced-font :height 1.0)
  (set-face-attribute 'variable-pitch nil :family proportionately-spaced-font :height 1.0))

;;; delete highlighted text when pasting
(use-package delsel
  :ensure nil
  :hook (after-init . delete-selection-mode))
(delete-selection-mode 1)

;;; Modus Setup
(use-package modus-themes
  :ensure t
  :demand t
  :bind (("<f5>" . modus-themes-toggle)
         ("C-<f5>" . modus-themes-select)
         ("M-S-<f5>" . modus-themes-rotate))
  :config
  (setq modus-themes-custom-auto-reload nil
        modus-themes-to-toggle '(modus-operandi modus-vivendi)
        modus-themes-to-rotate modus-themes-items
        modus-themes-mixed-fonts t
        modus-themes-variable-pitch-ui t
        modus-themes-italic-constructs t
        modus-themes-bold-constructs t
        modus-themes-completions '((t . (bold)))
        modus-themes-prompts '(bold)
        modus-themes-headings
        '((agenda-structure . (variable-pitch light 2.2))
          (agenda-date . (variable-pitch regular 1.3))
          (t . (regular 1.15))
          (0 . (variable-pitch 2.0))
          (1 . (variable-pitch 1.5))
          (2 . (variable-pitch 1.30))
          (3 . (variable-pitch 1.1))
          (4 . (variable-pitch 1.0))
          (5 . (variable-pitch 0.95))
          (6 . (variable-pitch 0.9))
          (7 . (variable-pitch 0.85))
          (8 . (variable-pitch 0.8))))
  (setq modus-themes-common-palette-overrides
        '((bg-mode-line-active bg-lavender)
          (fg-mode-line-active fg-main)
          (border-mode-line-active bg-mode-line-active)
          (border-mode-line-inactive bg-mode-line-inactive)
          (border-mode-line-active bg-magenta-intense))))
(load-theme 'modus-vivendi :no-confirm)

(file-name-shadow-mode 1)

(use-package ibuffer :ensure nil
  :config
  (setq ibuffer-expert t)
  (setq ibuffer-display-summary nil)
  (setq ibuffer-use-other-window nil)
  (setq ibuffer-show-empty-filter-groups nil)
  (setq ibuffer-default-sorting-mode 'filename/process)
  (setq ibuffer-title-face 'font-lock-doc-face)
  (setq ibuffer-use-header-line nil)
  (setq ibuffer-default-shrink-to-minimum-size nil)
  (setq ibuffer-formats
        '((mark modified read-only locked " "
                (name 30 30 :left :elide)
                " "
                (size 9 -1 :right)
                " "
                (mode 16 16 :left :elide)
                " " filename-and-process)
          (mark " "
                (name 16 -1)
                " " filename)))
  ;; (setq ibuffer-saved-filter-groups
  ;;       '(("Main"
  ;;          ("Directories" (mode . dired-mode))
  ;;          ("C++" (or
  ;;                  (mode . c++-mode)
  ;;                  (mode . c++-ts-mode)
  ;;                  (mode . c-mode)
  ;;                  (mode . c-ts-mode)
  ;;                  (mode . c-or-c++-ts-mode)))
  ;;          ("Python" (or
  ;;                     (mode . python-ts-mode)
  ;;                     (mode . c-mode)
  ;;                     (mode . python-mode)))
  ;;          ("Build" (or
  ;;                    (mode . make-mode)
  ;;                    (mode . makefile-gmake-mode)
  ;;                    (name . "^Makefile$")
  ;;                    (mode . change-log-mode)))
  ;;          ("Scripts" (or
  ;;                      (mode . shell-script-mode)
  ;;                      (mode . shell-mode)
  ;;                      (mode . sh-mode)
  ;;                      (mode . lua-mode)
  ;;                      (mode . bat-mode)))
  ;;          ("Config" (or
  ;;                     (mode . conf-mode)
  ;;                     (mode . conf-toml-mode)
  ;;                     (mode . toml-ts-mode)
  ;;                     (mode . conf-windows-mode)
  ;;                     (name . "^\\.clangd$")
  ;;                     (name . "^\\.gitignore$")
  ;;                     (name . "^Doxyfile$")
  ;;                     (name . "^config\\.toml$")
  ;;                     (mode . yaml-mode)))
  ;;          ("Web" (or
  ;;                  (mode . mhtml-mode)
  ;;                  (mode . html-mode)
  ;;                  (mode . web-mode)
  ;;                  (mode . nxml-mode)))
  ;;          ("CSS" (or
  ;;                  (mode . css-mode)
  ;;                  (mode . sass-mode)))
  ;;          ("JS" (or
  ;;                 (mode . js-mode)
  ;;                 (mode . rjsx-mode)))
  ;;          ("Markup" (or
  ;;                  (mode . markdown-mode)
  ;;                  (mode . adoc-mode)))
  ;;          ("Org" (mode . org-mode))
  ;;          ("LaTeX" (name . "\.tex$"))
  ;;          ("Magit" (or
  ;;                    (mode . magit-blame-mode)
  ;;                    (mode . magit-cherry-mode)
  ;;                    (mode . magit-diff-mode)
  ;;                    (mode . magit-log-mode)
  ;;                    (mode . magit-process-mode)
  ;;                    (mode . magit-status-mode)))
  ;;          ("Apps" (or
  ;;                   (mode . elfeed-search-mode)
  ;;                   (mode . elfeed-show-mode)))
  ;;          ("Fundamental" (or
  ;;                          (mode . fundamental-mode)
  ;;                          (mode . text-mode)))
  ;;          ("Emacs" (or
  ;;                    (mode . emacs-lisp-mode)
  ;;                    (name . "^\\*Help\\*$")
  ;;                    (name . "^\\*Custom.*")
  ;;                    (name . "^\\*Org Agenda\\*$")
  ;;                    (name . "^\\*info\\*$")
  ;;                    (name . "^\\*scratch\\*$")
  ;;                    (name . "^\\*Backtrace\\*$")
  ;;                    (name . "^\\*Messages\\*$")))))
  ;;       )
  ;; :hook
  ;; (ibuffer-mode . (lambda ()
  ;;                   (ibuffer-switch-to-saved-filter-groups "Main")))
)

(global-set-key (kbd "C-x C-b") 'ibuffer)

(use-package ibuffer-vc
  :ensure t
  ;; :after (ibuffer-vc)
  ;; :bind (:map ibuffer-mode-map
  ;;             ("<f12>" . ibuffer-vc-set-filter-groups-by-vc-root))
)
(eval-after-load 'ibuffer-vc
  '(progn
     (define-key ibuffer-mode-map (kbd "/ V") 'ibuffer-vc-set-filter-groups-by-vc-root)))

;;; EGLOT Setup
(require 'eglot)
(add-to-list
 'eglot-server-programs '((c++-mode c-mode) "clangd")) (add-hook
 'c-mode-hook 'eglot-ensure) (add-hook 'c++-mode-hook 'eglot-ensure)

;;; Attempts to get c++ modes to indent four spaces
(setq-default indent-tabs-mode nil)
(setq-default c-basic-offset 4)

;;; Delete trailing whitespace on save
(add-hook 'before-save-hook
          (lambda ()
            (unless (or (eq major-mode 'fundamental-mode)
                        (eq major-mode 'markdown-mode))
              (delete-trailing-whitespace))))

;;; Yasnippets setup
;; (require 'yasnippet)
;; (yas-global-mode)

(use-package vertico
  :ensure t
  :init
  (setq vertico-resize nil)
  (vertico-mode)
  :bind (:map vertico-map
              ("TAB" . minibuffer-complete) ;; Rebind TAB to standard
              ;;
              ;; The M-TAB below doesn't work seems like the key is
              ;; being escaped to the terminal even in the emacs gui
              ;; terminal.
              ;;
              ;; Optionally, keep vertico-insert on M-TAB
              ;; completion
              ;; ("M-TAB" . vertico-insert) add other
              ;; desired keybindings here
              ))

(use-package marginalia
  :ensure t
  :hook (after-init . marginalia-mode)
  :config
  (setq marginalia-max-relative-age 0)) ; absolute time

(add-hook 'rfn-eshadow-update-overlay-hook #'vertico-directory-tidy)

(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

(use-package nerd-icons-corfu
  :ensure t
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package nerd-icons-dired
  :ensure t
  :hook
  (dired-mode . nerd-icons-dired-mode))

(use-package nerd-icons-ibuffer
  :ensure t
  :hook (ibuffer-mode . nerd-icons-ibuffer-mode))

(setq dired-dwim-target 1)

(add-hook 'dired-mode-hook #'dired-hide-details-mode)

(defun dj/toggle-whitespace ()
  "Toggle the display of indentation and space characters."
  (interactive)
  (if (bound-and-true-p whitespace-mode)
      (whitespace-mode -1)
    (whitespace-mode)))

(defun dj/toggle-line-numbers ()
  "Toggle the display of line numbers.  Apply to all buffers."
  (interactive)
  (if (bound-and-true-p display-line-numbers-mode)
      (global-display-line-numbers-mode -1)
    (global-display-line-numbers-mode)))

(setq ediff-split-window-function 'split-window-horizontally)
(setq ediff-window-setup-function 'ediff-setup-windows-plain)

(use-package unfill
  :ensure t)

(use-package company
  :ensure t
  :init
  (add-hook 'after-init-hook 'global-company-mode)
  :config
  (setq company-idle-delay 0.1
        company-minimum-prefix-length 2
        company-selection-wrap-around t))

(setq org-agenda-files '("~/org"))

(setq org-capture-templates
      '(
        ("n" "Add a note" entry
         (file+olp+datetree "journal.org" "ENTRIES")
         "*  %^{Note Title}\n %?" :before-finalize org-set-tags-command)
        ("t" "Tasks")
        ("tt" "Add a task no deadline" entry
         (file+olp+datetree "journal.org" "ENTRIES")
         "* TODO [#A] %^{Enter Task Description} %(org-set-tags \"task\")\n%?")
        ("td" "Add a task with deadline" entry
         (file+olp+datetree "journal.org" "ENTRIES")
         "* TODO [#A] %^{Enter Task Description} %(org-set-tags \"task\")\n
            :PROPERTIES:
             DEADLINE: %^T
            :END:
            %?")
        ("s" "Snippet" entry
         (file+olp+datetree "journal.org" "ENTRIES")
         "* %^{Title} %(org-set-tags \"snippet\")
            :PROPERTIES:
            :Created: %U
            :Source: [[file:%F::%(with-current-buffer (org-capture-get :original-buffer) (number-to-string (line-number-at-pos)))]]
            :END:
            \n
            #+BEGIN_EXAMPLE
            %i
            #+END_EXAMPLE
            \n%?")
        ("f" "File Link" entry
         (file+olp+datetree "journal.org" "ENTRIES")
         "* [[file:%F::%(with-current-buffer (org-capture-get :original-buffer) (number-to-string (line-number-at-pos)))]] %(org-set-tags \"link\")"
         :immediate-finish t)
        ("a" "Appointment" entry
         (file+olp+datetree "journal.org" "ENTRIES")
         "* %^{Appointment} %(org-set-tags \"appointment\")
           :PROPERTIES:
            Location: %^{Venue}
            Address: %^{Address}
            Time : %^T
            Duration: %^{duration} %^{Unit of Time|hour|minute|day}(s)
           :END:\n
           %^{Purpose}"
         :empty-lines 1
         :immediate-finish t)
        )
      )

(setq global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)

(setq org-todo-keywords
    '((sequence "TODO(t)" "IN-PROGRESS(i)" "WAITING(w!|)" "|" "DONE(d!|)" "CANCELLED(c!|)")))
