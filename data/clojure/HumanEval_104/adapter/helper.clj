(defn check [c xs expected]
  (let [result (unique-digits xs)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
