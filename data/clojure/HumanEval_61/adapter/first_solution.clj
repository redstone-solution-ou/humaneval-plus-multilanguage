(ns solution)

(defn correct-bracketing?
  "`brackets` is a string of \"(\" and \")\".
  Returns true if every opening bracket has a corresponding closing bracket,
  false otherwise.

  (correct-bracketing? \"(\")      ;=> false
  (correct-bracketing? \"()\")     ;=> true
  (correct-bracketing? \"(()())\") ;=> true
  (correct-bracketing? \")(()\")   ;=> false"
  [brackets]
  (loop [cs (seq brackets)
         depth 0]
    (cond
      (neg? depth) false
      (nil? cs) (zero? depth)
      (= (first cs) \() (recur (next cs) (inc depth))
      :else (recur (next cs) (dec depth)))))
