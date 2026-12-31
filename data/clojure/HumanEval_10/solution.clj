(ns solution
  (:require [clojure.string :as str]))

(defn palindrome?
  "Returns true if the string s is a palindrome."
  [s]
  (= s (str/reverse s)))

(defn make-palindrome
  "Returns the shortest palindrome that begins with the string s.

  The idea of the algorithm is simple:
  - Find the longest suffix of s that is a palindrome.
  - Append to the end of s the reverse of the prefix that comes before
    the palindromic suffix.

  Examples:
    (make-palindrome \"\")     ;=> \"\"
    (make-palindrome \"cat\")  ;=> \"catac\"
    (make-palindrome \"cata\") ;=> \"catac\""
  [s]
  (loop [i 0]
    (if (palindrome? (subs s i))
      (str s (str/reverse (subs s 0 i)))
      (recur (inc i)))))
