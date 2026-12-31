(defn check [c operators operands expected]
  (let [result (do-algebra operators operands)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": (do-algebra " (pr-str operators) " " (pr-str operands)
                           ") returned " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
