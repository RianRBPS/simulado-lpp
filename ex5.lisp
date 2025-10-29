;; Exercício 5 - Common Lisp (equivalente do Exercício 4 em CL)
;; Matrícula: 202103778  Nome: Rian Rebouças Brito Pires Santana

(format t "Aluno: ~a (~a)~%~%" "Rian Rebouças Brito Pires Santana" "202103778")

(defparameter n 5)

(if (> n 0)
    (format t "n é positivo~%")
    (format t "n não é positivo~%"))

(cond
  ((= n 0) (format t "n é zero~%"))
  ((> n 0) (format t "n é maior que zero~%"))
  (t       (format t "n é negativo~%")))

(let ((contador 0))
  (loop while (< contador 5) do
        (incf contador)
        (format t "Contador: ~a~%" contador)))
