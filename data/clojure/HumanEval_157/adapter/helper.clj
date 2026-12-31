(defn check [c args expected]
  (let [result (apply right-angle-triangle? args)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
