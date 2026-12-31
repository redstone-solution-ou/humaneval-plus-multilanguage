(defn close-to? [result expected]
  (and (number? result)
       (let [r (double result)
             e (double expected)]
         (cond
           (Double/isNaN e) (Double/isNaN r)
           (Double/isInfinite e) (== r e)
           :else (<= (Math/abs (- r e))
                     (+ 1e-6 (* 1e-7 (Math/abs e))))))))

(defn check [c numbers expected]
  (let [result (mean-absolute-deviation numbers)]
    (when-not (close-to? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
