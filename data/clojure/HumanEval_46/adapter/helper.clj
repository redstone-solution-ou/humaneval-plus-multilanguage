(defn check [c n expected]
  (let [result (fib4 n)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": (fib4 " n ") returned " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
