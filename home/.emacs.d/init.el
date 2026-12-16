;; -*- lexical-binding: t; -*-

;; [[file:../etc/emacs.org::*basics][basics:1]]
(global-auto-revert-mode)
(global-hl-line-mode)
(global-prettify-symbols-mode)
(pending-delete-mode)
(setq inhibit-startup-screen t
      initial-scratch-message nil
      initial-major-mode 'fundamental-mode)
(setq c-default-style "bsd")
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(setq disabled-command-function nil)
(setq proced-enable-color-flag t)
(setq dictionary-server "dict.org")
(setq set-mark-command-repeat-pop t) ;; repeating C-SPC after popping, pops it
(setq view-read-only t) ;; pager bindings in all RO buffers
;; basics:1 ends here

;; [[file:../etc/emacs.org::*backup/autosave/lockfile hygiene][backup/autosave/lockfile hygiene:1]]
(setq auto-save-file-name-transforms '((".*" "~/.emacs.d/auto-save-list/" t)))
(setq auto-save-timeout 5)
(setq auto-save-visited-mode t)
(setq backup-directory-alist '(("." . "~/.emacs.d/backups")))
(setq backup-by-copying t) ;; copy files, don't rename them.
(setq delete-old-versions t)
(setq kept-new-versions 12)
(setq kept-old-versions 12)
(setq version-control t)
(setq create-lockfiles nil) ;; prevent creation of .#myfile.ext
;; backup/autosave/lockfile hygiene:1 ends here

;; [[file:../etc/emacs.org::*fill me in][fill me in:1]]
(setq fill-column 79)
(add-hook 'org-mode-hook 'auto-fill-mode)
(add-hook 'text-mode-hook 'auto-fill-mode)
;; fill me in:1 ends here

;; [[file:../etc/emacs.org::*try not to use packages!][try not to use packages!:1]]
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
  	("melpa" . "https://melpa.org/packages/")
  	("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(setq use-package-always-defer t
      use-package-enable-imenu-support t
      use-short-answers t)
;; try not to use packages!:1 ends here

;; [[file:../etc/emacs.org::*supertramp][supertramp:1]]
;; https://emacs.stackexchange.com/a/78660
(setq tramp-allow-unsafe-temporary-files t)
(setq password-cache-expiry 3600) ;nil to never expire during session
;; supertramp:1 ends here

;; [[file:../etc/emacs.org::*whoami][whoami:1]]
(setq user-full-name "~Not Toby"
      user-mail-address "0x2b@0xff.art")
;; whoami:1 ends here

;; [[file:../etc/emacs.org::*BINDINGS][BINDINGS:1]]
(keymap-global-set "M-%" 'query-replace-regexp)
(keymap-global-set "M-*" 'duplicate-line)
(keymap-global-set "C-;" 'comment-line)
(keymap-global-set "C-M-;" 'comment-box)
(keymap-global-set "C-*" 'copy-from-above-command)
(keymap-global-set "C-z" 'zap-up-to-char)
(keymap-global-set "C-c f r" 'rename-visited-file)
(keymap-global-set "C-c a" 'align-regexp)
(keymap-global-set "C-c b" 'browse-url-at-point)
(keymap-global-set "C-c e" 'eshell)
(keymap-global-set "C-c i" 'imenu)
(keymap-global-set "C-c m" 'man) ;; run sudo makewhatis or mandb
(keymap-global-set "C-c p" 'proced)
(keymap-global-set "C-c r" 'recentf)
(keymap-global-set "C-c s" 'shell)
(keymap-global-set "C-c t" 'ansi-term)
(keymap-global-set "C-c M-t p" 'transpose-paragraphs)
(keymap-global-set "C-c M-t r" 'transpose-regions)
(keymap-global-set "C-c M-t s" 'transpose-sexps)
(keymap-global-set "C-c c" 'compile)
(keymap-global-set "C-s-f" 'toggle-frame-fullscreen)
(keymap-global-set "C-s-m" 'toggle-frame-maximized)
(keymap-global-set "C-x C-b" 'ibuffer)
(keymap-global-set "C-x x s" 'sort-lines)
(keymap-global-set "C-x M-e" 'eval-buffer)
(keymap-global-set "C-x k" #'(lambda () (interactive) (kill-buffer (current-buffer))))
(keymap-global-set "C-x M-k" 'kill-buffer)
(keymap-global-set "C-x M-c" 'kill-emacs) ;; for killing the daemon
;; these are far superior to the defaults imho
(global-set-key [remap capitalize-word] 'capitalize-dwim)
(global-set-key [remap downcase-word] 'downcase-dwim)
(global-set-key [remap upcase-word] 'upcase-dwim)
;; BINDINGS:1 ends here

;; [[file:../etc/emacs.org::*delete-inside-delimiters][delete-inside-delimiters:1]]
(defun my/delete-inside-delimiters (arg)
  "Deletes the text within parentheses, brackets or quotes. With prefix
ARG, delete delimiters too."
  (interactive "P")
  ;; Search for a match on the same line, don't delete across lines
  (search-backward-regexp "[[{(<\"\']" (line-beginning-position))
  (forward-char)
  (let ((lstart (point)))
    (search-forward-regexp "[]})>\"\']" (line-end-position))
    (backward-char)
    (if arg
	  (kill-region (- lstart 1) (+ (point) 1))
	(kill-region lstart (point)))))

(keymap-global-set "C-c d" 'my/delete-inside-delimiters)
;; delete-inside-delimiters:1 ends here

;; [[file:../etc/emacs.org::*delete-this-file][delete-this-file:1]]
(defun my/delete-this-file ()
  "Delete the current file, and kill the buffer."
  (interactive)
  (or (buffer-file-name) (error "No file is currently being edited"))
  (when (yes-or-no-p (format "Really delete '%s'?"
                             (file-name-nondirectory buffer-file-name)))
    (delete-file (buffer-file-name) t)
    (kill-current-buffer)))

(keymap-global-set "C-c f d" #'my/delete-this-file)
(keymap-global-set "C-c f d" 'my/delete-this-file)
;; delete-this-file:1 ends here

;; [[file:../etc/emacs.org::*indent-buffer][indent-buffer:1]]
(defun my/indent-buffer ()
  "Indent the contents of a buffer."
  (interactive)
  (indent-region (point-min) (point-max)))

(keymap-global-set "M-i" 'my/indent-buffer)
;; indent-buffer:1 ends here

;; [[file:../etc/emacs.org::*emacs-startup][emacs-startup:1]]
(defun my/run-after-startup ()
  (if (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
  (if (fboundp 'tool-bar-mode) (tool-bar-mode -1))
  (if (fboundp 'tooltip-mode) (tooltip-mode -1))
  (if (not (eq system-type 'darwin))
      (if (fboundp 'menu-bar-mode) (menu-bar-mode -1)))

  (load-theme 'modus-vivendi)
  (cond
   ((find-font (font-spec :name "JetBrainsMono NF"))
    (set-frame-font "JetBrainsMono NF-13"))
   ((find-font (font-spec :name "Cascadia Code"))
    (set-frame-font "Cascadia Code-13"))
   ((find-font (font-spec :name "Cascadia Mono"))
    (set-frame-font "Cascadia Mono-13"))
   ((find-font (font-spec :name "Menlo"))
    (set-frame-font "Menlo-13"))
   ((find-font (font-spec :name "Monaco"))
    (set-frame-font "Monaco-13"))
   ((find-font (font-spec :name "DejaVu Sans Mono"))
    (set-frame-font "DejaVu Sans Mono-13"))
   ((find-font (font-spec :name "Monospace"))
    (set-frame-font "Monospace-13")))
  
  (column-number-mode)
  (display-battery-mode)
  (display-time)
  (electric-pair-mode)
  (global-subword-mode)
  (save-place-mode 1)
  
  (setq browse-url-browser-function 'browse-url-generic
  	browse-url-generic-program "librewolf")

  (when (executable-find "fd") find-program "fd")
  (when (executable-find "rg") grep-program "rg"))

(add-hook 'emacs-startup-hook #'my/run-after-startup)
;; emacs-startup:1 ends here

;; [[file:../etc/emacs.org::*kill-buffer-other-window][kill-buffer-other-window:1]]
(defun my/kill-buffer-other-window ()
  "Kill the buffer in the last used window."
  (interactive)
  ;; Window selection is used because point goes to a different window
  ;; if more than 2 windows are present
  (let ((current-window (selected-window))
        (other-window (get-mru-window t t t)))
    (select-window other-window)
    (kill-current-buffer)
    (select-window current-window)))

(keymap-global-set "C-c k" 'my/kill-buffer-other-window)
;; kill-buffer-other-window:1 ends here

;; [[file:../etc/emacs.org::*kill-region][kill-region:1]]
(defun ts-kill-region (arg)
  "Cut region or current ARG lines to kill ring."
  (interactive "p")
  (let (p1 p2)
    (if (use-region-p)
	(progn (setq p1 (region-beginning))
		 (setq p2 (region-end)))
	(progn (setq p1 (line-beginning-position))
	       (setq p2 (line-beginning-position (+ arg 1)))))
    (kill-region p1 p2)))

(global-set-key [remap kill-region] 'ts-kill-region)
;; kill-region:1 ends here

;; [[file:../etc/emacs.org::*kill-ring-save][kill-ring-save:1]]
(defun ts-kill-ring-save (arg)
  "Copy region or current ARG lines to kill ring."
  (interactive "p")
  (let (p1 p2)
    (if (use-region-p)
	(progn (setq p1 (region-beginning))
		 (setq p2 (region-end)))
	(progn (setq p1 (line-beginning-position))
	       (setq p2 (line-beginning-position (+ arg 1)))))
    (kill-ring-save p1 p2)
    (goto-char p2)))

(global-set-key [remap kill-ring-save] 'ts-kill-ring-save)
;; kill-ring-save:1 ends here

;; [[file:../etc/emacs.org::*last-buffer][last-buffer:1]]
(defun my/last-buffer ()
  "Switch back and forth between two buffers easily."
  (interactive)
  (switch-to-buffer (other-buffer (current-buffer) 1)))

(keymap-global-set "C-c l" 'my/last-buffer)
;; last-buffer:1 ends here

;; [[file:../etc/emacs.org::*move-beginning-of-line][move-beginning-of-line:1]]
(defun my/move-beginning-of-line ()
  "Move point back to indentation. If there is any non blank characters to
the left of the cursor. Otherwise point moves to beginning of line."
  (interactive)
  (if (= (point) (save-excursion (back-to-indentation) (point)))
	(beginning-of-line)
    (back-to-indentation)))

(global-set-key [remap move-beginning-of-line] 'my/move-beginning-of-line)
;; move-beginning-of-line:1 ends here

;; [[file:../etc/emacs.org::*move-lines][move-lines:1]]
(defmacro save-column (&rest body)
  `(let ((column (current-column)))
     (unwind-protect (progn ,@body) (move-to-column column))))
(put 'save-column 'lisp-indent-function 0)

(defun my/move-line-up ()
  (interactive)
  (save-column (transpose-lines 1) (forward-line -2)))

(defun my/move-line-down ()
  (interactive)
  (save-column (forward-line 1) (transpose-lines 1) (forward-line -1)))

(keymap-global-set "M-p" 'my/move-line-up)
(keymap-global-set "M-n" 'my/move-line-down)
;; move-lines:1 ends here

;; [[file:../etc/emacs.org::*new-morning-page][new-morning-page:1]]
(defun my/new-morning-page ()
  "Create Morning Page named YYYYmmdd.HHMMSS.txt."
  (interactive)
  (find-file (format-time-string "~/db/mp/%Y%m%d.%H%M%S.txt")))
;; new-morning-page:1 ends here

;; [[file:../etc/emacs.org::*save-filename][save-filename:1]]
(defun my/save-filename (arg)
  "Save current buffer filename to the kill ring.
With prefix ARG, omit path."
  (interactive "P")
  (let ((filename (if (equal major-mode 'dired-mode)
			(if arg
			    (file-name-nondirectory
			     (directory-file-name
			      (file-name-directory default-directory)))
			default-directory)
		      (if arg
			(file-name-nondirectory buffer-file-name)
			(buffer-file-name)))))
    (when filename
	(kill-new filename)
	(message "Saved '%s' to kill-ring!" filename))))

(keymap-global-set "C-c f w" 'my/save-filename)
;; save-filename:1 ends here

;; [[file:../etc/emacs.org::*save-whole-buffer][save-whole-buffer:1]]
(defun my/save-whole-buffer ()
  "Save the entire contents of the buffer to the kill ring."
  (interactive)
  (kill-ring-save (point-min) (point-max))
  (message "Saved whole buffer to kill ring :-)"))

(keymap-global-set "C-x M-w" 'my/save-whole-buffer)
;; save-whole-buffer:1 ends here

;; [[file:../etc/emacs.org::*sudo shenanigans][sudo shenanigans:1]]
(defun my/reopen-as-root ()
  "Re-open current file as root."
  (interactive)
  (find-alternate-file
   (concat (if (executable-find "doas") "/doas::" "/sudo::") buffer-file-name)))

(defun my/find-file-as-root (file-name)
  "Like find file, but opens the file as root."
  (interactive "FFind file (as root): ")
  (find-file
   (concat (if (executable-find "doas") "/doas::" "/sudo::") file-name)))

(keymap-global-set "C-c f s" 'my/reopen-as-root)
(keymap-global-set "C-x M-f" 'my/find-file-as-root)
;; sudo shenanigans:1 ends here

;; [[file:../etc/emacs.org::*system shenanignans][system shenanignans:1]]
(defun apple-p ()
  (eq 0 (shell-command "grep -iq apple /var/log/messages")))

(defun lenovo-p ()
  (eq 0 (shell-command "grep -iq lenovo /var/log/messages")))

(defun freebsd-p ()
  (string-match-p "freebsd" system-configuration))

(defun openbsd-p ()
  (string-match-p "openbsd" system-configuration))

(defun retina-display-p ()
  (> (string-to-number
      (shell-command-to-string
       "xdpyinfo | grep dimensions | awk '{print $2}' | awk -Fx '{print $1}'"))
     2000))
;; system shenanignans:1 ends here

;; [[file:../etc/emacs.org::*toggle-fill][toggle-fill:1]]
(defun my/toggle-fill ()
  "Like `fill-paragraph', but unfill if used twice."
  (interactive)
  (let ((fill-column
	 (if (eq last-command 'my/toggle-fill)
	       (progn (setq this-command nil)
		      (point-max))
	     fill-column)))
    (call-interactively #'fill-paragraph)))

(keymap-global-set "M-q" 'my/toggle-fill)
;; toggle-fill:1 ends here

;; [[file:../etc/emacs.org::*toggle-maximize-window][toggle-maximize-window:1]]
(defun ts-toggle-maximize-window ()
  "Temporarily maximize a window."
  (interactive)
  (if (= 1 (length (window-list)))
      (jump-to-register '_)
    (progn
      (window-configuration-to-register '_)
      (delete-other-windows))))

(keymap-global-set "C-c z" 'ts-toggle-maximize-window)
;; toggle-maximize-window:1 ends here

;; [[file:../etc/emacs.org::*DIRED][DIRED:1]]
(use-package dired
  :custom
  (delete-by-moving-to-trash t)
  (dired-dwim-target t) ; copy or move into other window
  (dired-listing-switches "-alh")
  (dired-recursive-copies 'always)
  (dired-recursive-deletes 'always)
  :config
  (when (not (eq system-type 'linux)) (setq dired-use-ls-dired 'nil))

  (defun my/dired-up-directory ()
    (interactive)
    (find-alternate-file ".."))

  (defun my/dired-get-size ()
    "Get cumlative size of marked or current item."
    (interactive)
    (let ((files (dired-get-marked-files)))
	(with-temp-buffer
	  (apply 'call-process "du" nil t nil "-sch" files)
	  (message "Size of all marked files: %s"
		   (progn
		     (re-search-backward "\\(^[0-9.,]+[A-Za-z]+\\).*total$")
		     (match-string 1))))))

  :bind (:map dired-mode-map
		("?" . my/dired-get-size)
		("b" . my/dired-up-directory)
		("f" . 'dired-find-alternate-file))
  :hook
  (dired-mode . dired-omit-mode))
;; DIRED:1 ends here

;; [[file:../etc/emacs.org::*make][make:1]]
(use-package flymake-mode
  :hook
  (prog-mode . flymake-mode)
  (json-mode . flymake-mode)
  (yaml-mode . flymake-mode)
  (shell-script-mode . flymake-mode))
;; make:1 ends here

;; [[file:../etc/emacs.org::*spell][spell:1]]
(use-package flyspell-mode
  :hook
  (org-mode . flyspell-mode)
  (prog-mode . flyspell-prog-mode)
  (shell-script-mode . flyspell-prog-mode)
  (text-mode . flyspell-mode))
;; spell:1 ends here

;; [[file:../etc/emacs.org::*GNUS][GNUS:1]]
(use-package gnus
  :config
  (setq gnus-select-method
    '(nnimap "gandi"
             (nnimap-address "mail.gandi.net")
             (nnimap-server-port 993)
             (nnimap-stream ssl)
             (nnimap-user "0x2b@0xff.art"))))
;; GNUS:1 ends here

;; [[file:../etc/emacs.org::*ICOMPLETE][ICOMPLETE:1]]
(use-package icomplete
  :custom
  (fido-vertical-mode t)
  (icomplete-compute-delay 0))
;; ICOMPLETE:1 ends here

;; [[file:../etc/emacs.org::*LINE NUMBERS][LINE NUMBERS:1]]
(use-package display-line-numbers
  :custom (display-line-numbers-type 'relative)
  :hook (prog-mode . display-line-numbers-mode))
;; LINE NUMBERS:1 ends here

;; [[file:../etc/emacs.org::*MISC][MISC:1]]
(use-package repeat :hook (emacs-startup . repeat-mode))
(use-package savehist :hook (emacs-startup . savehist-mode))
(use-package which-key :hook (emacs-startup . which-key-mode))
(use-package whitespace :bind ("C-c w" . whitespace-cleanup))
;; MISC:1 ends here

;; [[file:../etc/emacs.org::*ORG][ORG:1]]
(use-package org
  :custom
  (org-startup-folded t) ; start in overview mode
  (org-goto-interface 'outline-path-completionp)
  (org-outline-path-complete-in-steps nil)
  (org-use-speed-commands t)
  (org-babel-confirm-evaluate nil)
  :config
  (add-to-list 'org-modules 'org-tempo)
  ;; stop electric pair from closing > when spawning a src block
  (modify-syntax-entry ?< "." org-mode-syntax-table)

  (org-babel-do-load-languages
   'org-babel-load-languages
   '((shell . t)))

  (setq org-structure-template-alist
	  (append org-structure-template-alist
		  '(("cf" . "src conf")
		    ("el" . "src emacs-lisp")
		    ("go" . "src go")
		    ("kr" . "src c")
		    ("py" . "src python")
		    ("sh" . "src shell")
		    ("tx" . "src text"))))

  (defun my/tangle-emacs-org-on-save ()
    (interactive)
    (when (string-equal "emacs.org"
			  (file-name-nondirectory
			   (buffer-file-name (current-buffer))))
	(org-babel-tangle)))

  (defun my/compile-and-load-init ()
    (interactive)
    (when (string-equal "init.el"
			  (file-name-nondirectory
			   (buffer-file-name (current-buffer))))
	(byte-compile-file (buffer-file-name (current-buffer)))
	(load (buffer-file-name (current-buffer)))))

  :bind (:map org-mode-map ("C-c i" . org-goto))

  :hook
  (org-mode . auto-fill-mode)
  (after-save . my/tangle-emacs-org-on-save)
  (org-babel-post-tangle . my/compile-and-load-init))
;; ORG:1 ends here

;; [[file:../etc/emacs.org::*SHELL SCRIPT][SHELL SCRIPT:1]]
(use-package sh-script
  :hook (after-save . executable-make-buffer-file-executable-if-script-p))
;; SHELL SCRIPT:1 ends here

;; [[file:../etc/emacs.org::*SMTPMAIL][SMTPMAIL:1]]
(use-package smtpmail
  :custom
  (send-mail-function 'smtpmail-send-it)
  (smtpmail-default-smtp-server "mail.gandi.net")
  (smtpmail-smtp-service 465)
  (smtpmail-stream-type 'ssl))
;; SMTPMAIL:1 ends here

;; [[file:../etc/emacs.org::*VERSION CONTROL][VERSION CONTROL:1]]
(use-package vc
  :custom
  (vc-make-backup-files t)
  (version-control t)
  :bind ("C-x v d" . vc-dir-root))
;; VERSION CONTROL:1 ends here

;; [[file:../etc/emacs.org::*DEFAULT TEXT MODE][DEFAULT TEXT MODE:1]]
(use-package default-text-scale :ensure
  :config (default-text-scale-mode))
;; DEFAULT TEXT MODE:1 ends here

;; [[file:../etc/emacs.org::*HUNGRY DELETE][HUNGRY DELETE:1]]
(use-package hungry-delete :ensure
  :custom (hungry-delete-join-reluctantly t)
  :hook (emacs-startup . global-hungry-delete-mode))
;; HUNGRY DELETE:1 ends here

;; [[file:../etc/emacs.org::*VUNDO][VUNDO:1]]
(use-package vundo :ensure :bind ("C-c u" . vundo))
;; VUNDO:1 ends here
