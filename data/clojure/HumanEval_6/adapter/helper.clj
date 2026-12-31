(defn check [c paren-string expected]
  (let [result (parse-nested-parens paren-string)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
