(ns solution)

(defn- ceil-cube-root
  "Returns the smallest non-negative integer whose cube is at least n (n >= 0)."
  [n]
  (let [bits (.bitLength (biginteger n))]
    (loop [lo 0N
           hi (bigint (.shiftLeft BigInteger/ONE (int (inc (quot bits 3)))))]
      (if (< lo hi)
        (let [mid (quot (+ lo hi) 2)]
          (if (< (* mid mid mid) n)
            (recur (inc mid) hi)
            (recur lo mid)))
        lo))))

(defn cube?
  "Returns true if the integer a is the cube of some integer, false otherwise.

  a may be a long or a BigInt, and may be negative.
  You may assume the input is always valid.

  Examples:
    (cube? 1)   ;=> true
    (cube? 2)   ;=> false
    (cube? -1)  ;=> true
    (cube? 64)  ;=> true
    (cube? 0)   ;=> true
    (cube? 180) ;=> false"
  [a]
  (let [n (bigint (.abs (biginteger a)))
        root (ceil-cube-root n)]
    (== (* root root root) n)))
