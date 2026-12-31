(ns solution)

(defn- odd-letter?
  "True if c is a letter from a to z with an odd position in the alphabet."
  [c]
  (and (<= (int \a) (int c) (int \z))
       (odd? (- (int c) (int \a)))))

(defn split-words
  "Given a string of words, returns a vector of the words split on whitespace.
  If the text contains no space, splits on commas \\, instead. If it contains
  no commas either, returns the number of lower-case letters with an odd
  position in the alphabet, where \\a is 0, \\b is 1, ... \\z is 25.

  A space character is what selects the whitespace split. Empty strings never
  appear in the result, and when splitting on commas any other whitespace
  (such as a newline) also separates words.

  Examples:
    (split-words \"Hello world!\") ;=> [\"Hello\" \"world!\"]
    (split-words \"Hello,world!\") ;=> [\"Hello\" \"world!\"]
    (split-words \"abcdef\")       ;=> 3"
  [txt]
  (cond
    (.contains ^String txt " ") (vec (re-seq #"(?U)[^\s]+" txt))
    (.contains ^String txt ",") (vec (re-seq #"(?U)[^\s,]+" txt))
    :else (count (filter odd-letter? txt))))
