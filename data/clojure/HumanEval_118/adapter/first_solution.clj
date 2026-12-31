(ns solution)

(defn- vowel?
  [ch]
  (contains? #{\a \e \i \o \u \A \E \I \O \U} ch))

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
  (loop [i (- (count word) 2)]
    (cond
      (< i 1) ""
      (and (vowel? (.charAt word i))
           (not (vowel? (.charAt word (dec i))))
           (not (vowel? (.charAt word (inc i)))))
      (str (.charAt word i))
      :else (recur (dec i)))))
