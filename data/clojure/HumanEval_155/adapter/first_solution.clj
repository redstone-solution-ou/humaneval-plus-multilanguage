(ns solution)

(defn even-odd-count
  "Given an integer n (a long or a BigInt), returns a vector
  [even-count odd-count] of the number of even and odd decimal digits
  of n, respectively.

  Examples:
    (even-odd-count -12) ;=> [1 1]
    (even-odd-count 123) ;=> [1 2]"
  [n]
  (let [digits (remove #{\-} (str n))
        evens  (count (filter #{\0 \2 \4 \6 \8} digits))]
    [evens (- (count digits) evens)]))
