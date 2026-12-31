(defn check [c n expected]
  (let [result (make-a-pile n)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
