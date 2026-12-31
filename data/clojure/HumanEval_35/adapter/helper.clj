(defn matches? [result expected]
  (and (number? result)
       (or (== result expected)
           (and (float? expected)
                (<= (abs (- (double result) (double expected)))
                    (+ 1e-06 (* 1e-7 (abs (double expected)))))))))

(defn check [c coll expected]
  (let [result (max-element coll)]
    (when-not (matches? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
