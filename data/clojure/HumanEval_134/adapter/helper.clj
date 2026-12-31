(defn check [c txt expected]
  (let [result (last-char-is-a-letter? txt)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
