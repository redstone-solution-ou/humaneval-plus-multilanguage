(defn check [c numbers threshold expected]
  (let [result (has-close-elements? numbers threshold)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
