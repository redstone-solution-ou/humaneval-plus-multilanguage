(defn check [c n expected]
  (let [result (largest-divisor n)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": (largest-divisor " (pr-str n) ") returned "
                           (pr-str result) ", expected " (pr-str expected))
                      {})))))
