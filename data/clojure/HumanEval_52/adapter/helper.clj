(defn check [c numbers threshold expected]
  (let [result (below-threshold? numbers threshold)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
