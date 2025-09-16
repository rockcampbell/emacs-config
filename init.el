(setq inhibit-startup-message t)

(scroll-bar-mode -1)        ; Disable visible scrollbar
(tool-bar-mode -1)          ; Disable the toolbar
(tooltip-mode -1)           ; Disable tooltips
(set-fringe-mode 10)        ; Give some breathing room

(menu-bar-mode -1)            ; Disable the menu bar

(global-visual-line-mode 1)

;; Enable line numbers
(column-number-mode)
(global-display-line-numbers-mode t)

;; Disable Line Numbers for some modes
(dolist (mode '(org-mode-hook
                term-mode-hook
                shell-mode-hook
                treemacs-mode-hook
                eshell-mode-hook))
  (add-hook mode (lambda () (display-line-numbers-mode 0))))

(use-package which-key
  :init (which-key-mode)
  :diminish which-key-mode
  :config
  (setq which-key-idle-delay 0.3))

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-one t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

;; Make ESC quit prompts
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)

(use-package all-the-icons)

;; Initialize package sources
(require 'package)

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
			 ("org" . "https://orgmode.org/elpa/")
			 ("elpa" . "https://elpa.gnu.org/packages/")))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

;; Initialize use-package on non-Linux platforms
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)

(setq use-package-always-ensure t)(use-package org-bullets
  :hook (org-mode . org-bullets-mode)
  :custom
  (org-bullets-bullet-list '("◉" "○" "●" "○" "●" "○" "●")))

(font-lock-add-keywords 'org-mode
                          '(("^ *\\([-]\\) "
                             (0 (prog1 () (compose-region (match-beginning 1) (match-end 1) "•"))))))

(use-package ivy
  :diminish
  :bind (("C-s" . swiper)
         :map ivy-minibuffer-map
         ("TAB" . ivy-alt-done)
         ("C-l" . ivy-alt-done)
         ("C-j" . ivy-next-line)
         ("C-k" . ivy-previous-line)
         :map ivy-switch-buffer-map
         ("C-k" . ivy-previous-line)
         ("C-l" . ivy-done)
         ("C-d" . ivy-switch-buffer-kill)
         :map ivy-reverse-i-search-map
         ("C-k" . ivy-previous-line)
         ("C-d" . ivy-reverse-i-search-kill))
  :config
  (ivy-mode 1))

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

(use-package counsel
  :bind (("C-M-j" . 'counsel-switch-buffer)
         :map minibuffer-local-map
         ("C-r" . 'counsel-minibuffer-history))
  :custom
  (counsel-linux-app-format-function #'counsel-linux-app-format-function-name-only)
  :config
  (counsel-mode 1))


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("edb8220f5c2e7fceabe0e707a978fc824e26812c2dfef4186fb2eed5e766d5e2"
     default))
 '(package-selected-packages
   '(all-the-icons caroline-theme counsel doom-modeline doom-themes ivy
		   org-bullets visual-fill-column which-key-posframe)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(setq org-latex-compiler "xelatex")
(setq org-latex-pdf-process
      '("latexmk -%latex -bibtex -f -pdf -output-directory=%o %f"))
;; If you use minted for code blocks, add -shell-escape:
;; '("latexmk -%latex -shell-escape -bibtex -f -pdf -output-directory=%o %f")


;; Path to your Org files
(setq org-directory "~/org")

;; Files to be included in the agenda
(setq org-agenda-files
      '("~/org/todo.org"
        "~/org/calendar.org"
	"~/org/inbox.org"
	"~/org/notes.org"))

(global-set-key (kbd "C-c a") 'org-agenda)
(global-set-key (kbd "C-c c") 'org-capture)

(setq org-capture-templates
      '(("t" "Todo" entry (file+headline "~/org/todo.org" "Tasks")
         "* TODO %?\n  %i\n  %a")
        ("a" "Appointment" entry (file+headline "~/org/calendar.org" "Appointments")
         "* %?\n  %^T")))

(setq org-agenda-custom-commands
      '(("f" "Agenda from today forward"
         ((agenda "" ((org-agenda-start-day "today")
                      (org-agenda-span 14)  ;; change number of days
                      (org-agenda-start-on-weekday nil)))))))

(setq org-todo-keywords
  '((sequence "TODO"
      "MAYBE"
      "NEXT"
      "STARTED"
      "DELEGATED"
      "DONE" 
      "CANCELLED")))

;; Use Hunspell if available; fall back to Aspell
(cond
 ((executable-find "hunspell")
  (setq ispell-program-name "hunspell"
        ispell-dictionary "en_US"))   ; change to your preference, e.g., "en_GB"
 ((executable-find "aspell")
  (setq ispell-program-name "aspell"
        ispell-extra-args '("--sug-mode=ultra" "--lang=en_US"))))

;; Personal dictionary (where your added words go)
(setq ispell-personal-dictionary (expand-file-name "~/.emacs.d/.ispell_personal"))

;; Turn on live spell-check:
(add-hook 'text-mode-hook #'flyspell-mode)      ;; checks everything in text modes (Org, Markdown, etc.)
(add-hook 'prog-mode-hook #'flyspell-prog-mode) ;; only comments/strings in code

(setq org-tag-alist
      '(;; Places
       ("@home" . ?H)
       ("@work" . ?W)

       ;; Devices
       ("@computer" . ?C)
       ("@phone" . ?P)

       ;; Activities
       ("@planning" . ?n)
       ("@programming" . ?p)
       ("@writing" . ?w)
       ("@creative" . ?c)
       ("@email" . ?e)
       ("@calls" . ?a)
       ("@errands" . ?r))
      )

      
