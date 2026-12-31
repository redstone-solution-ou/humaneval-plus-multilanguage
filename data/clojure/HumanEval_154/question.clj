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
  (throw (UnsupportedOperationException. "not implemented")))
