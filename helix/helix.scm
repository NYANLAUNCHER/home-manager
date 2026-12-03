(require (prefix-in helix. "helix/commands.scm"))
(require (prefix-in helix.static. "helix/static.scm"))
(require "helix/editor.scm")
(require "cogs/package.scm")

(load-package "term.scm")

(require "cogs/git-blame.scm")
(provide
  shell
  git-add
  git-blame)

(define (current-path)
  (let* ([focus (editor-focus)]
         [focus-doc-id (editor->doc-id focus)])
    (editor-document->path focus-doc-id)))

;;@doc
;; Specialized shell implementation, where % is a wildcard for the current file
(define (shell . args)
  (helix.run-shell-command
    (string-join
      ;; Replace the % with the current file
      (map (lambda (x) (if (equal? x "%") (current-path) x)) args)
      " ")))

;;@doc
;; Adds the current file to git
(define (git-add)
  (shell "git" "add" "%"))

;; xxd.hx
;; emulates these keys:
;; %|xxd ; to convert to hex format
;; %|xxd -r ; to revert to original format
(provide xxd-dump xxd-revert)

(define (xxd-dump)
  (shell "pipe" "xxd" "%"))

(define (xxd-revert)
  (shell "pipe" "xxd" "-r" "%"))
