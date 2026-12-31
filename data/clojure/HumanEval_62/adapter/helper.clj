(defn value-matches? [result expected]
  (if (float? expected)
    (and (number? result)
         (<= (abs (- (double result) expected))
             (+ 1e-06 (* 1e-7 (abs expected)))))
    (= result expected)))

(defn check [c xs expected]
  (let [result (derivative xs)]
    (when-not (and (sequential? result)
                   (= (count result) (count expected))
                   (every? true? (map value-matches? result expected)))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
