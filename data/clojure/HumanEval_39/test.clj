(ns test
  (:require [clojure.test :refer [deftest is run-tests]]
            [solution :refer :all]))

(defn check [c n expected]
  (let [result (prime-fib n)]
    (when-not (= result expected)
      (throw (ex-info (str "case " c ": got " (pr-str result)
                           ", expected " (pr-str expected))
                      {})))))

(defn chunk-0000 []
  (check 0 1 2)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 0 HEP_OK_TOKEN"))
  (check 1 2 3)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 1 HEP_OK_TOKEN"))
  (check 2 3 5)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 2 HEP_OK_TOKEN"))
  (check 3 4 13)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 3 HEP_OK_TOKEN"))
  (check 4 5 89)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 4 HEP_OK_TOKEN"))
  (check 5 6 233)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 5 HEP_OK_TOKEN"))
  (check 6 7 1597)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 6 HEP_OK_TOKEN"))
  (check 7 8 28657)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 7 HEP_OK_TOKEN"))
  (check 8 9 514229)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 8 HEP_OK_TOKEN"))
  (check 9 10 433494437)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 9 HEP_OK_TOKEN"))
  (check 10 11 2971215073)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 10 HEP_OK_TOKEN"))
  (check 11 12 99194853094755497)
  (when (zero? (+ (:fail @clojure.test/*report-counters* 0) (:error @clojure.test/*report-counters* 0))) (println "ok 11 HEP_OK_TOKEN")))

(deftest cases
  (chunk-0000))

(let [result (run-tests 'test)]
  (System/exit (if (zero? (+ (:fail result) (:error result))) 0 1)))
