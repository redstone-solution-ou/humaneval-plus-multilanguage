(ns solution
  (:require [clojure.string :as str]))

(defn- prime-number?
  [n]
  (and (> n 1)
       (not-any? #(zero? (rem n %))
                 (take-while #(<= (* % %) n) (iterate inc 2)))))

(defn words-in-sentence
  "Given a string `sentence` made of words separated by a space, returns a
  string of the words whose lengths are prime numbers, joined by a space and
  in the same order as in the original sentence.

  Examples:

    (words-in-sentence \"This is a test\")       ;=> \"is\"
    (words-in-sentence \"lets go for swimming\") ;=> \"go for\"

  Constraints:
    * 1 <= (count sentence) <= 100
    * sentence contains only letters and spaces"
  [sentence]
  (->> (str/split sentence #"\s+")
       (filter #(prime-number? (count %)))
       (str/join " ")))
