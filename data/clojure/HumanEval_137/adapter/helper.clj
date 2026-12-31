(defn matches? [result expected]
  (cond
    (nil? expected) (nil? result)
    (float? expected) (and (float? result)
                           (or (== result expected)
                               (<= (abs (- result expected))
                                   (+ 1e-6 (* 1e-7 (abs expected))))))
    (integer? expected) (and (integer? result) (== result expected))
    :else (= result expected)))

(defn check [c a b expected]
  (let [result (compare-one a b)]
    (when-not (matches? result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
