(ns solution)

(defn- prime?
  [n]
  (and (> n 1)
       (not-any? #(zero? (rem n %))
                 (take-while #(<= (* % %) n) (iterate inc 2)))))

(defn prime-length?
  "Returns true if the length of the string s is a prime number, false otherwise.
  The length is the number of Unicode code points in s.

  Examples:
  (prime-length? \"Hello\")   ;=> true
  (prime-length? \"abcdcba\") ;=> true
  (prime-length? \"kittens\") ;=> true
  (prime-length? \"orange\")  ;=> false"
  [s]
  (prime? (.codePointCount ^String s 0 (count s))))
