(defn check [c n p expected]
  (let [actual (modp n p)]
    (when-not (= expected actual)
      (throw (ex-info (str "case " c ": got " (pr-str actual)
                           ", expected " (pr-str expected))
                      {})))))
