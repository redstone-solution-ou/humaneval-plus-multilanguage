(ns solution)

(defn triples-sum-to-zero?
  "Takes a vector of integers. Returns true if three elements at distinct
  positions in the vector sum to zero, and false otherwise.

  (triples-sum-to-zero? [1 3 5 0])
  ;=> false
  (triples-sum-to-zero? [1 3 -2 1])
  ;=> true
  (triples-sum-to-zero? [1 2 3 7])
  ;=> false
  (triples-sum-to-zero? [2 4 -5 3 9 7])
  ;=> true
  (triples-sum-to-zero? [1])
  ;=> false"
  [numbers]
  (let [v (vec numbers)
        n (count v)]
    (boolean
     (some zero?
           (for [i (range n)
                 j (range (inc i) n)
                 k (range (inc j) n)]
             (+ (v i) (v j) (v k)))))))
