(ns solution)

(defn circular-shift
  "Circular shift the digits of the integer x: shift the digits right by shift
  and return the result as a string.
  If shift > number of digits, return the digits reversed.
  x and shift are non-negative integers of any size (long or BigInt).

  (circular-shift 12 1) ;=> \"21\"
  (circular-shift 12 2) ;=> \"12\""
  [x shift]
  (let [s (str x)
        n (count s)]
    (if (> shift n)
      (apply str (reverse s))
      (let [i (- n (long shift))]
        (str (subs s i) (subs s 0 i))))))
