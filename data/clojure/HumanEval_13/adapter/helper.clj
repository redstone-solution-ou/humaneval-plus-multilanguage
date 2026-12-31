(defn check [c a b expected]
  (let [result (greatest-common-divisor a b)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
