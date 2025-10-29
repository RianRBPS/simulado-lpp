;; Exercício 1 - Common Lisp
;; Matrícula: 202103778  Nome: Rian Rebouças Brito Pires Santana

(format t "Aluno: ~a (~a)~%~%" "Rian Rebouças Brito Pires Santana" "202103778")

(format t "lista: ~a~%" (sort '(1 3 2 5 4) #'<))
(format t "lista: ~a~%" (sort '(1 3 2 5 4) #'>))

;; (b) Em Common Lisp, #'< é açúcar sintático para (function <) e #'> é (function >).
