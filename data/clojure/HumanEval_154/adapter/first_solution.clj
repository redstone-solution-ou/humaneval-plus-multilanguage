(ns solution)

(defn cyclic-pattern?
  "Given two words (strings) `a` and `b`, returns true if `b` or any of its
  rotations is a substring of `a`, and false otherwise.

  (cyclic-pattern? \"abcd\" \"abd\")      ;=> false
  (cyclic-pattern? \"hello\" \"ell\")     ;=> true
  (cyclic-pattern? \"whassup\" \"psus\")  ;=> false
  (cyclic-pattern? \"abab\" \"baa\")      ;=> true
  (cyclic-pattern? \"efef\" \"eeff\")     ;=> false
  (cyclic-pattern? \"himenss\" \"simen\") ;=> true"
  [a b]
  (let [n       (count b)
        doubled (str b b)]
    ;; Every rotation of b is a window of length n in b+b.
    ;; An empty b still has one rotation: itself.
    (boolean
     (some (fn [i]
             (.contains ^String a ^String (subs doubled i (+ i n))))
           (range (max 1 n))))))
