(defn check [c coll expected]
  (let [result (largest-smallest-integers coll)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
