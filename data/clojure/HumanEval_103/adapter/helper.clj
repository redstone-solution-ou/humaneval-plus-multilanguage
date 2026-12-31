(defn check [c n m expected]
  (let [result (rounded-avg n m)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": (rounded-avg " n " " m ") returned "
                           (pr-str result) ", expected " (pr-str expected))
                      {})))))
