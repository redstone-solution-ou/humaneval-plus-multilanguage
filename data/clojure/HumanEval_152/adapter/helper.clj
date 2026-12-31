(defn check [c game guess expected]
  (let [result (compare-guesses game guess)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
