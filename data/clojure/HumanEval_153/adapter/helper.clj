(defn check [c class-name extensions expected]
  (let [result (strongest-extension class-name extensions)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
