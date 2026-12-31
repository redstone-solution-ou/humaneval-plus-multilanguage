(defn check [c numbers expected]
  (let [result (triples-sum-to-zero? numbers)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
