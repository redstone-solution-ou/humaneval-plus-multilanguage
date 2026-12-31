(ns solution)

(defn- balanced?
  "Returns true if the numbers of q read the same in both directions."
  [q]
  (every? true? (map == q (reverse q))))

(defn will-it-fly?
  "Returns true if the object q will fly, and false otherwise.

  q is a vector of numbers and w is the maximum possible weight, an integer.
  The object q will fly if it is balanced (it is a palindromic vector) and the
  sum of its elements is less than or equal to the maximum possible weight w.

  Examples:

    (will-it-fly? [1 2] 5)   ;=> false
    ;; 1+2 is less than the maximum possible weight, but it's unbalanced.

    (will-it-fly? [3 2 3] 1) ;=> false
    ;; it's balanced, but 3+2+3 is more than the maximum possible weight.

    (will-it-fly? [3 2 3] 9) ;=> true
    ;; 3+2+3 is less than the maximum possible weight, and it's balanced.

    (will-it-fly? [3] 5)     ;=> true
    ;; 3 is less than the maximum possible weight, and it's balanced."
  [q w]
  (and (<= (reduce + q) w)
       (balanced? q)))
