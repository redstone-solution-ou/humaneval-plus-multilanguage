(ns solution
  (:require [clojure.string :as str]))

(defn is-bored
  "You'll be given a string of words, and your task is to count the number
  of boredoms. A boredom is a sentence that starts with the word \"I\".
  Sentences are delimited by '.', '?' or '!'.

  For example:
  (is-bored \"Hello world\")
  ;; => 0
  (is-bored \"The sky is blue. The sun is shining. I love this weather\")
  ;; => 1"
  [s]
  ;; Each sentence is trimmed of its leading whitespace before the test.
  (->> (str/split s #"[.?!]")
       (map #(str/replace % #"(?U)^[\s\x1c-\x1f]+" ""))
       (filter #(str/starts-with? % "I "))
       count))
