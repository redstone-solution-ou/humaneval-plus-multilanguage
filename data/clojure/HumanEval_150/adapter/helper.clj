(defn check [c n x y expected]
  (let [result (x-or-y n x y)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
