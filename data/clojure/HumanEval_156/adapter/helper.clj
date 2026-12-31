(defn check [c number expected]
  (let [result (int-to-mini-roman number)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))
