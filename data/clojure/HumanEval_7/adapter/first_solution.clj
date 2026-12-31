(ns solution
  (:require [clojure.string :as str]))

(defn filter-by-substring
  "Returns the elements of strings that contain substring, in their original order.

  (filter-by-substring [] \"a\")
  ;; => []
  (filter-by-substring [\"abc\" \"bacd\" \"cde\" \"array\"] \"a\")
  ;; => [\"abc\" \"bacd\" \"array\"]"
  [strings substring]
  (filterv #(str/includes? % substring) strings))
