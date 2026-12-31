(defn close-enough? [result expected]
  (and (number? result)
       (or (== result expected)
           (and (float? expected)
                (<= (abs (- (double result) expected))
                    (+ 1e-6 (* 1e-7 (abs expected))))))))

(defn same-numbers? [result expected]
  (and (sequential? result)
       (= (count result) (count expected))
       (every? true? (map close-enough? result expected))))

(defn check [c numbers expected]
  (let [result (get-positive numbers)]
    (when-not (same-numbers? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
