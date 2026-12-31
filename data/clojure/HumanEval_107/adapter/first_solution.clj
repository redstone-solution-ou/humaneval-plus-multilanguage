(ns solution)

(defn- palindrome?
  "Returns true if the decimal representation of n is a palindrome."
  [n]
  (let [s (str n)]
    (= s (apply str (reverse s)))))

(defn even-odd-palindrome
  "Given a positive integer n, returns a vector [even odd] with the number of
  even and odd integer palindromes that fall within the range from 1 to n,
  inclusive.

  Example 1:

    (even-odd-palindrome 3) ;=> [1 2]

    The integer palindromes are 1, 2, 3. One of them is even, and two of them
    are odd.

  Example 2:

    (even-odd-palindrome 12) ;=> [4 6]

    The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
    even, and six of them are odd.

  Notes:
    1. 1 <= n <= 10^3
    2. The returned vector has the number of even and odd integer palindromes,
       in that order."
  [n]
  (let [palindromes (filter palindrome? (range 1 (inc n)))]
    [(count (filter even? palindromes))
     (count (filter odd? palindromes))]))
