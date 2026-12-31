(defn close? [result expected]
  (and (number? result)
       (<= (abs (- (double result) (double expected)))
           (+ 1e-06 (* 1e-7 (abs (double expected)))))))

(defn check [c n expected]
  (let [result (tri n)]
    (when-not (and (sequential? result)
                   (= (count result) (count expected))
                   (every? true? (map close? result expected)))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
