(ns solution
  (:require [clojure.string :as str]))

(defn anti-shuffle
  "Takes a string and returns an ordered version of it.

  The ordered version of a string is a string where every word (words are
  separated by spaces) is replaced by a new word whose characters are
  arranged in ascending order based on ASCII value.

  Note: the order of the words and the blank spaces in the sentence must be
  kept.

  For example:
    (anti-shuffle \"Hi\")             ;=> \"Hi\"
    (anti-shuffle \"hello\")          ;=> \"ehllo\"
    (anti-shuffle \"Hello World!!!\") ;=> \"Hello !!!Wdlor\""
  [s]
  (str/replace s #"[^ ]+" (fn [word] (apply str (sort word)))))
