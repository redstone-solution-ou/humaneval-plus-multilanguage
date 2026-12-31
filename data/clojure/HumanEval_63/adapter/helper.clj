(defn check [c n expected]
  (let [result (fibfib n)]
    (when-not (and (integer? result) (== result expected))
      (throw (ex-info (str "case " c ": (fibfib " n ") returned " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
