(ns solution)

(defn how-many-times
  "Returns the number of times substring occurs in the string s.
  Overlapping occurrences are counted.

  (how-many-times \"\" \"a\")
  ;=> 0
  (how-many-times \"aaa\" \"a\")
  ;=> 3
  (how-many-times \"aaaa\" \"aa\")
  ;=> 3"
  [^String s ^String substring]
  (count (filter (fn [i] (.startsWith s substring (int i)))
                 (range (inc (- (count s) (count substring)))))))
