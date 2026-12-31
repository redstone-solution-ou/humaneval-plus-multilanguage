(defn check [c s substring expected]
  (let [result (how-many-times s substring)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
