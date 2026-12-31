(ns solution)

(defn count-distinct-characters
  "Given a string `s`, returns the number of distinct characters (regardless
  of case) that it consists of.

  A character is a Unicode code point, not a byte or a UTF-16 unit: a
  supplementary character (a surrogate pair) counts as one character. The case
  is ignored by converting the whole string to lower case, with the
  locale-independent Unicode mapping, before counting its distinct code points.

  (count-distinct-characters \"xyzXYZ\") ;=> 3
  (count-distinct-characters \"Jerry\")  ;=> 4"
  [^String s]
  (-> s
      (.toLowerCase java.util.Locale/ROOT)
      .codePoints
      .distinct
      .count))
