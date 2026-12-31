(defn check [c planet1 planet2 expected]
  (let [result (bf planet1 planet2)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
