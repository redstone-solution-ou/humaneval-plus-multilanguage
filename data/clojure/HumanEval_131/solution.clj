(ns solution)

(defn digits
  "Given a positive integer n (a long or a BigInt of any size), returns the
  product of its odd digits. Returns 0 if all the digits are even.

  For example:
    (digits 1)   ;=> 1
    (digits 4)   ;=> 0
    (digits 235) ;=> 15"
  [n]
  (let [odds (->> (str n)
                  (map #(long (Character/digit (char %) 10)))
                  (filter odd?))]
    (if (seq odds)
      (reduce *' odds)
      0)))
