(defn value-matches? [result expected]
  (cond
    (and (number? result) (float? expected))
    (or (== result expected)
        (<= (Math/abs (- (double result) (double expected)))
            (+ 1e-6 (* 1e-7 (Math/abs (double expected))))))

    (and (number? result) (number? expected))
    (== result expected)

    :else
    (= result expected)))

(defn check [c coll expected]
  (let [result (unique coll)]
    (when-not (and (sequential? result)
                   (= (count result) (count expected))
                   (every? true? (map value-matches? result expected)))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
