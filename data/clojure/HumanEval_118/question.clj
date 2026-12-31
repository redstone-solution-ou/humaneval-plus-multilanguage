(ns solution)

(defn get-closest-vowel
  "Given a word, returns the vowel closest to the right end of the word that
  stands between two consonants (case sensitive), as a one-character string.

  Vowels at the beginning and the end of the word don't count. Returns the
  empty string if no vowel meets the above condition.

  You may assume that the given string contains English letters only.

  Examples:
    (get-closest-vowel \"yogurt\") ;=> \"u\"
    (get-closest-vowel \"FULL\")   ;=> \"U\"
    (get-closest-vowel \"quick\")  ;=> \"\"
    (get-closest-vowel \"ab\")     ;=> \"\""
  [^String word]
  (throw (UnsupportedOperationException. "not implemented")))
