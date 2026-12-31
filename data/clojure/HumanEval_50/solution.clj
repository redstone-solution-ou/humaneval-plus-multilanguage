(ns solution)

;; Returns the string `s` encoded by shifting every character by 5 in the
;; alphabet. A character is a Unicode code point, not a byte or a UTF-16 unit.
(defn encode-shift [s]
  (->> (.toArray (.codePoints ^String s))
       (map (fn [cp] (char (+ (mod (- (+ cp 5) (int \a)) 26) (int \a)))))
       (apply str)))

;; Takes as input a string `s` encoded with the `encode-shift` function.
;; Returns the decoded string.
;;
;; A character is a Unicode code point, not a byte or a UTF-16 unit. The input
;; may hold characters outside a-z, including non-ASCII ones: apply to them the
;; same arithmetic as `encode-shift`, with a shift of 5 in the other direction,
;; so that each code point of `s` gives exactly one letter from a to z.
(defn decode-shift [s]
  (->> (.toArray (.codePoints ^String s))
       (map (fn [cp] (char (+ (mod (- cp 5 (int \a)) 26) (int \a)))))
       (apply str)))
