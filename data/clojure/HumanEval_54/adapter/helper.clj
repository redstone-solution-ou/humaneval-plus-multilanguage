(defn check [c s0 s1 expected]
  (let [result (same-chars? s0 s1)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
