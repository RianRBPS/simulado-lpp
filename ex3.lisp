;; Exercício 3 - Common Lisp
;; Matrícula: 202103778  Nome: Rian Rebouças Brito Pires Santana

(format t "Aluno: ~a (~a)~%~%" "Rian Rebouças Brito Pires Santana" "202103778")

(defparameter numbers '(1 2 3))
(defparameter squares (mapcar (lambda (x) (* x x)) numbers))
(format t "Soma: ~a~%" (reduce #'+ squares))

;; (b) Explicações:
;;    - lambda: cria uma função anônima (sem nome), aqui usada para calcular x^2.
;;    - mapcar: aplica a função a cada elemento da lista (mapeamento), produzindo uma nova lista.
;;    - reduce: combina os elementos de uma lista usando uma função binária (aqui +), acumulando um resultado.
