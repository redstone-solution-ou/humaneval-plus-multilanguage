(defn number-matches? [result expected]
  (if (float? expected)
    (and (number? result)
         (<= (Math/abs (- (double result) (double expected)))
             (+ 1e-6 (* 1e-7 (Math/abs (double expected))))))
    (= result expected)))

(defn numbers-match? [result expected]
  (and (sequential? result)
       (= (count result) (count expected))
       (every? true? (map number-matches? result expected))))

(defn check [c numbers expected]
  (let [result (incr-list numbers)]
    (when-not (numbers-match? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
