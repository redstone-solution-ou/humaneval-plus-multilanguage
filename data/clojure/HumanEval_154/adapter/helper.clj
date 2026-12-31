(defn check [c a b expected]
  (let [result (cyclic-pattern? a b)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
