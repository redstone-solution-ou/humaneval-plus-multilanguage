(defn check [c coll expected]
  (let [result (sort-array coll)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
