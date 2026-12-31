(defn check [c lst1 lst2 expected]
  (let [result (total-match lst1 lst2)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
