(ns solution)

(defn choose-num
  "Takes two positive integers x and y and returns the biggest even integer
  in the range [x, y], inclusive. If there is no such number, returns -1.

  Examples:
    (choose-num 12 15) ;=> 14
    (choose-num 13 12) ;=> -1"
  [x y]
  (let [candidate (if (even? y) y (dec y))]
    (if (>= candidate x)
      candidate
      -1)))
