(defn check [c nums expected]
  (let [result (skjkasdkd nums)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
