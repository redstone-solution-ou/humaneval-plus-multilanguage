(defn check [c interval1 interval2 expected]
  (let [result (intersection interval1 interval2)]
    (when-not (= expected result)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
