(defn close-enough? [result expected]
  (and (number? result)
       (let [r (double result)
             e (double expected)]
         (or (== r e)
             (and (Double/isNaN r) (Double/isNaN e))
             (and (Double/isFinite r)
                  (Double/isFinite e)
                  (<= (Math/abs (- r e))
                      (+ 1e-06 (* 1e-7 (Math/abs e)))))))))

(defn check [c a h expected]
  (let [result (triangle-area a h)]
    (when-not (close-enough? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
