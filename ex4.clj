;; Exercício 4 - Clojure
;; Matrícula: 202103778  Nome: Rian Rebouças Brito Pires Santana

(println (str "Aluno: Rian Rebouças Brito Pires Santana (202103778)\n"))

(def n 5)
(if (> n 0)
  (println "n é positivo")
  (println "n não é positivo"))

(cond
  (= n 0)  (println "n é zero")
  (> n 0)  (println "n é maior que zero")
  :else    (println "n é negativo"))

(def contador (atom 0))
(loop []
  (when (< @contador 5)
    (swap! contador inc)
    (println "Contador:" @contador)
    (recur)))

;; (b) Explicações:
;;    - def: define um símbolo/variável no namespace atual.
;;    - swap! (swap): aplica uma função a um átomo e troca seu valor pelo resultado, de forma atômica.
;;    - recur: forma especial para recursão de cauda (tail call) no mesmo ponto (loop/função), evitando estouro de pilha.
