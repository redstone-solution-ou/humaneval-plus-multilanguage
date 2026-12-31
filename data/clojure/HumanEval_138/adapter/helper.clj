(defn check [c n expected]
  (let [result (equal-to-sum-even? n)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
