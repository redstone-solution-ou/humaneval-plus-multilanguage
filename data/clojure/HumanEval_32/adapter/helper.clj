(defn check-value-at [xs x]
  (reduce + 0.0 (map-indexed (fn [i coeff] (* (double coeff) (Math/pow (double x) (double i)))) xs)))

(defn check-is-zero [xs x]
  (let [x (double x)
        d (* 1e-6 (max 1.0 (Math/abs x)))
        lo (double (check-value-at xs (- x d)))
        hi (double (check-value-at xs (+ x d)))]
    (or (<= (Math/abs (double (check-value-at xs x))) 1e-4)
        (zero? lo)
        (zero? hi)
        (neg? (* (Math/signum lo) (Math/signum hi))))))

(defn check [c xs expected]
  (let [actual (find-zero xs)]
    (when-not (and (number? actual)
                   (check-is-zero xs actual))
      (throw (ex-info (str "case " c ": got " (pr-str actual)
                           ", which is not a zero of the function (value not within 1e-4 of zero"
                           " and no sign change around it); expected a zero such as "
                           (pr-str expected))
                      {})))))
