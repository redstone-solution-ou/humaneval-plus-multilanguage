(defn check-item-matches? [result expected]
  (or (= result expected)
      (and (float? expected)
           (number? result)
           (<= (abs (- (double result) expected))
               (+ 1e-06 (* 1e-7 (abs expected)))))))

(defn check-list-matches? [result expected]
  (and (sequential? result)
       (= (count result) (count expected))
       (every? true? (map check-item-matches? result expected))))

(defn check [c xs expected]
  (let [result (sort-even xs)]
    (when-not (check-list-matches? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
