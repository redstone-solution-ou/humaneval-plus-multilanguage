(ns solution)

(defn correct-bracketing?
  "`brackets` is a string of \"<\" and \">\".
  Returns true if every opening bracket has a corresponding closing bracket,
  false otherwise.

  (correct-bracketing? \"<\")      ;=> false
  (correct-bracketing? \"<>\")     ;=> true
  (correct-bracketing? \"<<><>>\") ;=> true
  (correct-bracketing? \"><<>\")   ;=> false"
  [brackets]
  (let [depth (reduce (fn [depth bracket]
                        (let [depth (if (= bracket \<) (inc depth) (dec depth))]
                          (if (neg? depth) (reduced depth) depth)))
                      0
                      brackets)]
    (zero? depth)))
