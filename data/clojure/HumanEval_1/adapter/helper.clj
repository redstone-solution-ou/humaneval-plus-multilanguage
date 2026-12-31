(defn check [c paren-string expected]
  (let [result (separate-paren-groups paren-string)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
