(defn close? [result expected]
  (and (number? result)
       (let [r (double result)
             e (double expected)]
         (or (== r e)
             (<= (Math/abs (- r e))
                 (+ 1e-06 (* 1e-7 (Math/abs e))))))))

(defn check [c number expected]
  (let [result (solution/truncate-number number)]
    (when-not (close? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
