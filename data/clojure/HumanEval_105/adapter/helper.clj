(defn check [c arr expected]
  (let [result (by-length arr)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": by-length returned "
                           (pr-str result)
                           ", expected "
                           (pr-str expected))
                      {})))))
