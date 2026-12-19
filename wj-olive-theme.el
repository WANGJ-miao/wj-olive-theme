(deftheme wj-olive
  "wj's personal olive green theme, I love green!")

;; paren-match会让光标背景色变成我设置的绿色, 然后光标所在的字符又会变成背景色, 所以就导致了光标是黄色, 光标下的(是绿色, 可读性很差, 所以这里让光标所在的匹配的不高亮
(custom-theme-set-variables
 'wj-olive
 '(show-paren-highlight-openparen nil))

;; (custom-theme-set-faces THEME &rest ARGS)
;; ARGS: a list , entry: (FACE SPEC [NOW [COMMENT]])
;; SPEC should be a "face spec", i.e., an alist of the form
;; ((DISPLAY . ATTS)...)
;; where DISPLAY is a form specifying conditions to match certain terminals and ATTS is a property list (ATTR VALUE ATTR VALUE...)

(let ((bg-1         "#191B14") ;oklch(0.2174 0.0136 120.49)
      (bg           "#24261D") ;oklch(0.2634 0.0164 117.72)
      (bg+1         "#303326") ;oklch(0.3139 0.0227 118.28)
      (bg+2         "#414532") ;oklch(0.3809 0.0313 117.57)
      (bg+3         "#5c6247") ;oklch(0.4837 0.0423 117.57)
      (fg-1         "#D8D5BF") ;oklch(0.8695 0.0298 100.63)
      (fg           "#f2ead3") ;oklch(0.9373 0.0316 91.03)
      (olive-blue   "#7ca6b4") ;oklch(0.7    0.05   220)
      (olive-cyan   "#92C6AF") ;oklch(0.7836 0.0636 165.74) 青绿色
      (olive-green  "#b8d88d") ;oklch(0.8409 0.1047 127.3)
      (olive-sage   "#ACB993") ;oklch(0.7655 0.0543 123.03) 鼠尾草绿, 一种低饱和度, 安静的绿色
      (olive-yellow "#EBCB80") ;oklch(0.8531 0.1007 87.18)
      (olive-brown  "#A49A7F") ;oklch(0.6875 0.0397 90.12)
      (olive-red    "#DC8880") ;oklch(0.7124 0.1045 25.87)
      (olive-purple "#CAACCA") ;oklch(0.7799 0.0535 326.08)
      )
  (custom-theme-set-faces
    'wj-olive

    ;; Basic
    `(default ((t (:foreground ,fg :background ,bg))))
    `(cursor ((t (:background ,olive-yellow))))
    `(fringe ((t (:background ,bg))))
    `(vertical-border ((t (:foreground ,bg+3))))
    `(region ((t (:background ,bg+3))))
    `(highlight ((t (:background ,bg+2))))
    `(hl-line ((t (:background ,bg+1))))
    `(shadow ((t (:foreground ,olive-brown))))
    `(minibuffer-prompt ((t (:foreground ,olive-green))))
    `(link ((t (:foreground ,olive-cyan :underline t))))
    `(link-visited ((t (:foreground ,olive-purple :underline t))))
    ;; added by ai
    `(border ((t (:foreground ,bg+2 :background ,bg-1))))
    `(internal-border ((t (:background ,bg))))
    `(window-divider ((t (:foreground ,bg+3))))
    `(match ((t (:foreground ,bg :background ,olive-cyan))))
    `(secondary-selection ((t (:background ,bg+2))))
    `(trailing-whitespace ((t (:background ,olive-red))))
    `(tooltip ((t (:foreground ,fg :background ,bg+2))))

    ;; Font Lock
    `(font-lock-builtin-face ((t (:foreground ,olive-yellow))))
    `(font-lock-comment-face ((t (:foreground ,olive-brown))))
    `(font-lock-comment-delimiter-face ((t (:foreground ,olive-brown))))
    `(font-lock-constant-face ((t (:foreground ,olive-cyan))))
    `(font-lock-doc-face ((t (:foreground ,olive-sage :slant italic))))
    `(font-lock-string-face ((t (:foreground ,olive-green))))
    `(font-lock-function-name-face ((t (:foreground ,olive-blue))))
    `(font-lock-keyword-face ((t (:foreground ,olive-yellow :weight bold))))
    `(font-lock-type-face ((t (:foreground ,olive-purple))))
    `(font-lock-variable-name-face ((t (:foreground ,fg-1))))
    `(font-lock-preprocessor-face ((t (:foreground ,olive-cyan))))
    `(font-lock-warning-face ((t (:foreground ,olive-red))))

    ;; compilation
    `(compilation-info ((t (:foreground ,olive-green))))
    ;; added by ai
    `(compilation-warning ((t (:foreground ,olive-yellow :weight bold))))
    `(compilation-error ((t (:foreground ,olive-red :weight bold))))
    `(compilation-mode-line-fail ((t (:foreground ,olive-red :weight bold))))
    `(compilation-mode-line-exit ((t (:foreground ,olive-green :weight bold))))
    `(compilation-mode-line-run ((t (:foreground ,olive-yellow))))
    `(compilation-line-number ((t (:foreground ,olive-cyan))))
    `(compilation-column-number ((t (:foreground ,olive-sage))))

    ;; Completion
    `(completions-annotations ((t (:inherit shadow))))
    `(completions-common-part ((t (:foreground ,olive-green :weight bold))))
    `(completions-first-difference ((t (:foreground ,olive-yellow))))

    ;; Diff
    `(diff-added ((t (:foreground ,olive-green :extend t))))
    `(diff-removed ((t (:foreground ,olive-red :extend t))))
    `(diff-changed ((t (:foreground ,olive-yellow))))
    `(diff-header ((t (:foreground ,fg-1 :background ,bg+2 :extend t))))
    `(diff-file-header ((t (:foreground ,olive-yellow :background ,bg+1 :weight bold :extend t))))
    `(diff-hunk-header ((t (:foreground ,olive-cyan :background ,bg+1))))
    `(diff-refine-added ((t (:foreground ,bg :background ,olive-green))))
    `(diff-refine-removed ((t (:foreground ,bg :background ,olive-red))))

    ;; Line Numbers
    `(line-number ((t (:inherit default :foreground ,olive-brown :background ,bg))))
    `(line-number-current-line ((t (:inherit line-number :foreground ,olive-yellow :weight bold))))

    ;; Mode Line
    `(mode-line ((t (:background ,bg+2 :foreground ,fg :box nil))))
    `(mode-line-inactive ((t (:background ,bg+1 :foreground ,olive-brown :box nil))))
    `(mode-line-buffer-id ((t (:foreground ,olive-yellow :weight bold))))

    ;; info
    `(info-xref ((t (:foreground ,olive-cyan))))
    `(info-xref-visited ((t (:foreground ,olive-purple))))
    `(info-title-1 ((t (:foreground ,olive-yellow :weight bold))))
    `(info-title-2 ((t (:foreground ,olive-green :weight bold))))
    `(info-title-3 ((t (:foreground ,olive-cyan :weight bold))))
    `(info-title-4 ((t (:foreground ,olive-blue :weight bold))))
    `(info-header-node ((t (:foreground ,olive-yellow :weight bold))))
    `(info-header-xref ((t (:foreground ,olive-cyan))))

    ;; Help
    `(help-key-binding ((t (:foreground ,olive-yellow :background ,bg+1))))

    ;; Diagnostics
    `(error ((t (:foreground ,olive-red))))
    `(warning ((t (:foreground ,olive-yellow))))
    `(success ((t (:foreground ,olive-green))))

    ;; Search
    `(isearch ((t (:foreground ,bg :background ,olive-yellow))))
    `(lazy-highlight ((t (:background ,bg+3))))
    `(isearch-fail ((t (:foreground ,bg :background ,olive-red))))

    ;; Parentheses
    (setq show-paren-highlight-openparen nil) 
    `(show-paren-match ((t (:foreground ,bg :background ,olive-green))))
    `(show-paren-mismatch ((t (:foreground ,bg :background ,olive-red))))

    ;; Dired
    `(dired-directory ((t (:foreground ,olive-cyan :weight bold))))
    `(dired-ignored ((t (:foreground ,olive-brown))))
    `(dired-symlink ((t (:foreground ,olive-yellow))))
    `(dired-flagged ((t (:foreground ,olive-red :weight bold))))
    `(dired-mark ((t (:foreground ,olive-green :weight bold))))
    `(dired-marked ((t (:foreground ,olive-green :weight bold))))
    `(dired-warning ((t (:inherit warning))))
    `(dired-header ((t (:foreground ,olive-blue :weight bold))))

    ;; company-mode
    `(company-tooltip ((t (:foreground ,fg :background ,bg+1))))
    `(company-tooltip-annotation ((t (:foreground ,olive-brown :background ,bg+1))))
    `(company-tooltip-annotation-selection ((t (:foreground ,olive-brown :background ,bg-1))))
    `(company-tooltip-selection ((t (:foreground ,fg :background ,bg-1))))
    `(company-tooltip-mouse ((t (:background ,bg-1))))
    `(company-tooltip-common ((t (:foreground ,olive-green))))
    `(company-tooltip-common-selection ((t (:foreground ,olive-green))))
    `(company-scrollbar-fg ((t (:background ,bg-1))))
    `(company-scrollbar-bg ((t (:background ,bg+2))))
    `(company-preview ((t (:background ,olive-green))))
    `(company-preview-common ((t (:foreground ,olive-green :background ,bg-1))))

    ;;Eshell
    `(eshell-prompt ((t (:foreground ,olive-green :weight bold))))
    `(eshell-ls-backup ((t (:foreground ,olive-brown))))
    `(eshell-ls-directory ((t (:foreground ,olive-blue :weight bold))))
    `(eshell-ls-executable ((t (:foreground ,olive-green))))
    `(eshell-ls-symlink ((t (:foreground ,olive-cyan))))

    ;; Flymake
    `(flymake-error ((t (:underline (:style wave :color ,olive-red)))))
    `(flymake-warning ((t (:underline (:style wave :color ,olive-yellow)))))
    `(flymake-note ((t (:underline (:style wave :color ,olive-cyan)))))

    ;; Flyspell
    `(flyspell-incorrect ((t (:underline (:style wave :color ,olive-red)))))
    `(flyspell-duplicate ((t (:underline (:style wave :color ,olive-yellow)))))

    ;; Org mode, added by ai, I may use it in the future
    `(org-level-1 ((t (:foreground ,olive-yellow :weight bold))))
    `(org-level-2 ((t (:foreground ,olive-green :weight bold))))
    `(org-level-3 ((t (:foreground ,olive-cyan :weight bold))))
    `(org-level-4 ((t (:foreground ,olive-purple))))
    `(org-level-5 ((t (:foreground ,olive-blue))))
    `(org-level-6 ((t (:foreground ,olive-sage))))
    `(org-level-7 ((t (:foreground ,fg-1))))
    `(org-level-8 ((t (:foreground ,olive-brown))))
    `(org-todo ((t (:foreground ,olive-red :weight bold))))
    `(org-done ((t (:foreground ,olive-green :weight bold))))
    `(org-upcoming-deadline ((t (:foreground ,olive-yellow))))
    `(org-agenda-structure ((t (:foreground ,olive-blue :weight bold))))
    `(org-column ((t (:background ,bg-1))))
    `(org-column-title ((t (:background ,bg-1 :underline t :weight bold))))
    `(org-code ((t (:foreground ,olive-cyan))))
    `(org-verbatim ((t (:foreground ,olive-sage))))
    `(org-link ((t (:inherit link))))
    `(org-date ((t (:foreground ,olive-cyan :underline t))))
    `(org-meta-line ((t (:foreground ,olive-brown))))
    `(org-block ((t (:background ,bg-1 :extend t))))
    `(org-block-begin-line ((t (:foreground ,olive-brown :background ,bg+1 :extend t))))
    `(org-block-end-line ((t (:foreground ,olive-brown :background ,bg+1 :extend t))))

    ;; Whitespace, added by ai
    `(whitespace-space ((t (:foreground ,bg+3))))
    `(whitespace-tab ((t (:foreground ,bg+3))))
    `(whitespace-hspace ((t (:foreground ,bg+3))))
    `(whitespace-newline ((t (:foreground ,bg+3))))
    `(whitespace-line ((t (:background ,bg+1))))
    `(whitespace-trailing ((t (:foreground ,bg :background ,olive-red))))
    `(whitespace-empty ((t (:foreground ,bg :background ,olive-yellow))))
    `(whitespace-indentation ((t (:foreground ,olive-yellow :background ,bg+2))))
    `(whitespace-space-after-tab ((t (:foreground ,olive-yellow :background ,bg+2))))
    `(whitespace-space-before-tab ((t (:foreground ,olive-yellow :background ,bg+2))))

    ;; Tab Bar, added by ai
    `(tab-bar ((t (:background ,bg-1 :foreground ,fg-1))))
    `(tab-bar-tab ((t (:background ,bg :foreground ,olive-yellow :weight bold))))
    `(tab-bar-tab-inactive ((t (:background ,bg+1 :foreground ,olive-brown))))
    
    ;; Terminal, added by ai
    `(term-color-black ((t (:foreground ,bg-1 :background ,bg-1))))
    `(term-color-red ((t (:foreground ,olive-red :background ,olive-red))))
    `(term-color-green ((t (:foreground ,olive-green :background ,olive-green))))
    `(term-color-yellow ((t (:foreground ,olive-yellow :background ,olive-yellow))))
    `(term-color-blue ((t (:foreground ,olive-blue :background ,olive-blue))))
    `(term-color-magenta ((t (:foreground ,olive-purple :background ,olive-purple))))
    `(term-color-cyan ((t (:foreground ,olive-cyan :background ,olive-cyan))))
    `(term-color-white ((t (:foreground ,fg :background ,fg))))

    ;; Miscellaneous, added by ai
    `(custom-state ((t (:foreground ,olive-green))))
    `(header-line ((t (:foreground ,fg-1 :background ,bg+1 :box nil))))
    `(which-func ((t (:foreground ,olive-purple))))
    `(sh-quoted-exec ((t (:foreground ,olive-red))))
    `(holiday ((t (:foreground ,olive-red))))

    ;; Ido
    `(ido-first-match ((t (:foreground ,olive-yellow :weight bold))))
    `(ido-only-match ((t (:foreground ,olive-green :weight bold))))
    `(ido-subdir ((t (:foreground ,olive-blue))))
    `(ido-indicator ((t (:foreground ,olive-cyan))))
    `(ido-incomplete-regexp ((t (:foreground ,olive-red))))
    `(ido-virtual ((t (:foreground ,olive-brown :slant italic))))

  )
)

(provide-theme 'wj-olive)

;; (load-theme THEME &optional NO-CONFIRM NO-ENABLE)
;; (load-theme 'wj-olive t)
