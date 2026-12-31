(defn close? [result expected]
  (and (number? result)
       (let [r (double result)
             e (double expected)]
         (if (or (Double/isNaN e) (Double/isInfinite e))
           (zero? (Double/compare r e))
           (<= (Math/abs (- r e))
               (+ 1e-6 (* 1e-7 (Math/abs e))))))))

(defn check [c numbers expected]
  (let [result (find-closest-elements numbers)]
    (when-not (and (sequential? result)
                   (= (count result) (count expected))
                   (every? true? (map close? result expected)))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
