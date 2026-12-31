(defn check [c q w expected]
  (let [result (will-it-fly? q w)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
