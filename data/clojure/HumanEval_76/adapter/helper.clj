(defn check [c x n expected]
  (let [result (simple-power? x n)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": (simple-power? " x " " n ") returned "
                           (pr-str result) ", expected " (pr-str expected))
                      {})))))
