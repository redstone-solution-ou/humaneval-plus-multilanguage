(defn close-to? [result expected]
  (and (number? result)
       (<= (abs (- (double result) (double expected)))
           (+ 1e-06 (* 1e-7 (abs (double expected)))))))

(defn check [c a b side-c expected]
  (let [result (triangle-area a b side-c)]
    (when-not (close-to? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
