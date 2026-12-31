(ns solution)

(def ^:private vowels (set "aeiouAEIOU"))

(defn- count-consonants
  "Returns the number of consonants in word."
  [word]
  (count (remove vowels word)))

(defn select-words
  "Given a string s and a natural number n, returns a vector of all the words
  of s that contain exactly n consonants, in the order in which they appear
  in s.
  If the string s is empty, returns an empty vector.
  Note: you may assume that the input string contains only letters and spaces.

  Examples:
    (select-words \"Mary had a little lamb\" 4) ;=> [\"little\"]
    (select-words \"Mary had a little lamb\" 3) ;=> [\"Mary\" \"lamb\"]
    (select-words \"simple white space\" 2)     ;=> []
    (select-words \"Hello world\" 4)            ;=> [\"world\"]
    (select-words \"Uncle sam\" 3)              ;=> [\"Uncle\"]"
  [s n]
  (filterv #(= n (count-consonants %)) (re-seq #"\S+" s)))
