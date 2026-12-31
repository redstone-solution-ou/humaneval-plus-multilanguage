(ns solution)

(def ^:private prime-digits
  #{\2 \3 \5 \7 \B \D})

(defn hex-key
  "Takes a hexadecimal number as a string and returns the number of its
  hexadecimal digits that are primes (a prime number, or a prime, is a natural
  number greater than 1 that is not a product of two smaller natural numbers).

  Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
  Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
  So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).

  Note: you may assume that the input is always a correct hexadecimal number or
  an empty string, and that the symbols A, B, C, D, E, F are always uppercase.

  Examples:
    (hex-key \"AB\")               ;=> 1
    (hex-key \"1077E\")            ;=> 2
    (hex-key \"ABED1A33\")         ;=> 4
    (hex-key \"123456789ABCDEF0\") ;=> 6
    (hex-key \"2020\")             ;=> 2"
  [hex]
  (count (filter prime-digits hex)))
