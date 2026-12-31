(defn check [c grid k expected]
  (let [result (min-path grid k)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
