(ns solution)

(defn same-chars?
  "Returns true if the two words s0 and s1 have the same set of characters,
  regardless of order and of how many times each character occurs.

  (same-chars? \"eabcdzzzz\" \"dddzzzzzzzddeddabc\") ;=> true
  (same-chars? \"abcd\" \"dddddddabc\") ;=> true
  (same-chars? \"dddddddabc\" \"abcd\") ;=> true
  (same-chars? \"eabcd\" \"dddddddabc\") ;=> false
  (same-chars? \"abcd\" \"dddddddabce\") ;=> false
  (same-chars? \"eabcdzzzz\" \"dddzzzzzzzddddabc\") ;=> false"
  [s0 s1]
  (letfn [(code-points [^String s]
            (set (iterator-seq (.iterator (.codePoints s)))))]
    (= (code-points s0) (code-points s1))))
