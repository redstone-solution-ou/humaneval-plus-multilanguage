(ns solution)

(defn- choose-3
  "Number of ways to choose 3 items among k."
  [k]
  (quot (* k (- k 1) (- k 2)) 6))

(defn get-max-triples
  "Given a positive integer n, consider the integer sequence a of length n
  where, for each i (1 <= i <= n), a[i] = i * i - i + 1.

  Returns the number of triples (a[i], a[j], a[k]) with i < j < k such that
  a[i] + a[j] + a[k] is a multiple of 3.

  Example:

    (get-max-triples 5) ;=> 1

  Explanation: a is [1 3 7 13 21], and the only valid triple is [1 7 13]."
  [n]
  ;; a[i] mod 3 is 0 when i mod 3 is 2, and 1 otherwise. A sum of three such
  ;; residues is a multiple of 3 only when all three are equal.
  (let [zeros (quot (inc n) 3)
        ones  (- n zeros)]
    (+ (choose-3 zeros) (choose-3 ones))))
