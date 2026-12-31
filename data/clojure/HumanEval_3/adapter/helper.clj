(defn check [c operations expected]
  (let [result (solution/below-zero? operations)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
