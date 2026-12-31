(defn close-to? [result expected]
  (let [r (double result)
        e (double expected)]
    (cond
      (Double/isNaN e) (Double/isNaN r)
      (Double/isInfinite e) (== r e)
      :else (<= (Math/abs (- r e))
                (+ 1e-6 (* 1e-7 (Math/abs e)))))))

(defn matches? [result expected]
  (cond
    (sequential? expected) (and (sequential? result)
                                (= (count result) (count expected))
                                (every? true? (map matches? result expected)))
    (float? expected) (and (number? result) (close-to? result expected))
    :else (= result expected)))

(defn check [c coll expected]
  (let [result (sort-third coll)]
    (when-not (matches? result expected)
      (throw (ex-info (str "case " c ": got "
                           (pr-str (if (sequential? result) (vec result) result))
                           ", expected " (pr-str expected))
                      {})))))
