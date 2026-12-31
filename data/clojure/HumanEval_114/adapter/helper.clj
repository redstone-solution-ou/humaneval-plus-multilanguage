(defn check [c nums expected]
  (let [result (min-sub-array-sum nums)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
