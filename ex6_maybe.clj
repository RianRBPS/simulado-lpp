;; Exercício 6 - Clojure (Monad Maybe)
;; Matrícula: 202103778  Nome: Rian Rebouças Brito Pires Santana

(println (str "Aluno: Rian Rebouças Brito Pires Santana (202103778)\n"))

;; (a) O que é uma função mônada?
;;     Monadas são estruturas que encapsulam computações com contexto (ex.: possibilidade de falha, efeitos, estado),
;;     fornecendo duas operações principais: 'return' (ou 'unit'), que injeta um valor puro no contexto,
;;     e 'bind' (>>=), que encadeia funções que produzem valores nesse contexto, preservando e propagando o contexto.

;; Implementação simples da monada Maybe em Clojure:
(defn maybe-return [v] {:type :just :value v})
(def maybe-nothing {:type :nothing})

(defn maybe-bind [m f]
  (if (= (:type m) :nothing)
    m
    (let [v (:value m)]
      (f v))))

;; Função util: divisão segura (retorna nothing se divisão por zero)
(defn safe-div [a b]
  (if (zero? b)
    maybe-nothing
    (maybe-return (/ a b))))

;; Demonstração (b) e (c): usando return/unit e bind (>>=)
(let [a (maybe-return 10)
      r1 (maybe-bind a (fn [x] (safe-div x 2)))      ; 10 / 2 = 5
      r2 (maybe-bind r1 (fn [y] (safe-div y 0)))     ; falha -> nothing
      r3 (maybe-bind (maybe-return 8) (fn [z] (safe-div z 4)))]
  (println "Ex6 -> a:" a)
  (println "Ex6 -> r1:" r1)
  (println "Ex6 -> r2 (divisão por zero -> nothing):" r2)
  (println "Ex6 -> r3:" r3))
