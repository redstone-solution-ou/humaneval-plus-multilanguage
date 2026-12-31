(ns solution)

(def ^:private vowels (set "aeiouAEIOU"))

(defn vowels-count
  "Takes a string representing a word and returns the number of vowels in
  the string. Vowels in this case are 'a', 'e', 'i', 'o', 'u', in lower or
  upper case. Here, 'y' is also a vowel, but only when it is at the end of
  the given word.

  Examples:
    (vowels-count \"abcde\") ;=> 2
    (vowels-count \"ACEDY\") ;=> 3"
  [s]
  (+ (count (filter vowels s))
     (if (contains? #{\y \Y} (last s)) 1 0)))
