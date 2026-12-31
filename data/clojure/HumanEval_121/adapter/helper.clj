(defn check [c coll expected]
  (let [result (sum-odd-at-even-positions coll)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
