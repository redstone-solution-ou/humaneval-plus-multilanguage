(defn check [c lst1 lst2 expected]
  (let [result (exchange lst1 lst2)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
