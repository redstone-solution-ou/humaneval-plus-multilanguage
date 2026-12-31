(defn check [c n expected]
  (let [result (factorize n)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": (factorize " (pr-str n) ") returned "
                           (pr-str result) ", expected " (pr-str expected))
                      {})))))
