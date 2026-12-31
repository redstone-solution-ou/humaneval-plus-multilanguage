(defn close-to? [result expected]
  (and (number? result)
       (<= (abs (- (double result) (double expected)))
           (+ 1e-6 (* 1e-7 (abs (double expected)))))))

(defn check [c xs expected]
  (let [result (median xs)]
    (when-not (close-to? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
