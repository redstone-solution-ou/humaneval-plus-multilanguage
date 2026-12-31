(ns solution)

(defn encode-cyclic
  "Returns the string encoded by cycling groups of three characters.
  A trailing group of fewer than three characters is left unchanged."
  [s]
  (->> (partition-all 3 s)
       (mapcat (fn [[a b c :as group]]
                 (if (= 3 (count group))
                   [b c a]
                   group)))
       (apply str)))

(defn decode-cyclic
  "Takes as input a string encoded with the encode-cyclic function.
  Returns the decoded string."
  [s]
  (->> (partition-all 3 s)
       (mapcat (fn [[a b c :as group]]
                 (if (= 3 (count group))
                   [c a b]
                   group)))
       (apply str)))
