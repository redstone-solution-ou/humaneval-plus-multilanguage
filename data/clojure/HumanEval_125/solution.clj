(ns solution)

(defn- odd-letter?
  "True if the code point cp is a lower-case letter with an odd position in the
  alphabet, where the position is its distance from \\a."
  [cp]
  (and (Character/isLowerCase (int cp))
       (odd? (- (int cp) (int \a)))))

(defn split-words
  "Given a string of words, returns a vector of the words split on whitespace.
  If the text contains no whitespace, splits on commas \\, instead. If it
  contains no commas either, returns the number of lower-case letters with an
  odd position in the alphabet, where \\a is 0, \\b is 1, ... \\z is 25.

  Examples:
    (split-words \"Hello world!\") ;=> [\"Hello\" \"world!\"]
    (split-words \"Hello,world!\") ;=> [\"Hello\" \"world!\"]
    (split-words \"abcdef\")       ;=> 3"
  [txt]
  (cond
    (re-find #"[ \n\r\t]" txt) (vec (re-seq #"(?U)[^\s\x1c-\x1f]+" txt))
    ;; A word is not empty: the split on commas gives no empty word.
    (.contains ^String txt ",") (vec (remove empty? (.split ^String txt "," -1)))
    :else (count (filter odd-letter? (iterator-seq (.iterator (.codePoints ^String txt)))))))
