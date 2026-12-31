(ns solution)

(defn palindrome?
  "Checks if the given string is a palindrome.

  (palindrome? \"\")      ;=> true
  (palindrome? \"aba\")   ;=> true
  (palindrome? \"aaaaa\") ;=> true
  (palindrome? \"zbcd\")  ;=> false"
  [^String text]
  (= text (str (.reverse (StringBuilder. text)))))
