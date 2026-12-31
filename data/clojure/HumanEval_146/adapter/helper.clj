(defn check [c nums expected]
  (let [result (special-filter nums)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": (special-filter " (pr-str nums) ") returned "
                           (pr-str result) ", expected " (pr-str expected))
                      {})))))
