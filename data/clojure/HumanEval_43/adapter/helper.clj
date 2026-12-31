(defn check [c numbers expected]
  (let [result (pairs-sum-to-zero? numbers)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
