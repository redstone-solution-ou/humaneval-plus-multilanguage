(defn check [c strings prefix expected]
  (let [result (filter-by-prefix strings prefix)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
