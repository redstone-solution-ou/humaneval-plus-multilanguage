(defn check [c file-name expected]
  (let [result (file-name-check file-name)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
