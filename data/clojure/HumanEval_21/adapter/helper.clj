(defn close-enough? [result expected]
  (and (number? result)
       (let [r (double result)
             e (double expected)]
         (or (== r e)
             (<= (Math/abs (- r e))
                 (+ 1e-06 (* 1e-7 (Math/abs e))))))))

(defn check [c numbers expected]
  (let [result (rescale-to-unit numbers)
        result (if (sequential? result) (vec result) result)]
    (when-not (and (vector? result)
                   (= (count result) (count expected))
                   (every? true? (map close-enough? result expected)))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
