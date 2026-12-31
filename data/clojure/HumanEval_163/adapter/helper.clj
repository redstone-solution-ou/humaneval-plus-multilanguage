(defn check [c a b expected]
  (let [result (generate-integers a b)]
    (when-not (and (sequential? result) (= expected result))
      (throw (ex-info (str "case " c ": (generate-integers " a " " b ") returned "
                           (pr-str result) ", expected " (pr-str expected))
                      {})))))
