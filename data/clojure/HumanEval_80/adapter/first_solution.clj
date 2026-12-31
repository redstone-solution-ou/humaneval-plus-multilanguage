(ns solution)

(defn happy?
  "Returns true if the string s is happy, false otherwise.

  A string is happy if its length is at least 3 and every 3 consecutive
  letters are distinct.

  For example:
  (happy? \"a\")    ;=> false
  (happy? \"aa\")   ;=> false
  (happy? \"abcd\") ;=> true
  (happy? \"aabb\") ;=> false
  (happy? \"adb\")  ;=> true
  (happy? \"xyy\")  ;=> false"
  [s]
  (and (>= (count s) 3)
       (every? #(apply distinct? %) (partition 3 1 s))))
