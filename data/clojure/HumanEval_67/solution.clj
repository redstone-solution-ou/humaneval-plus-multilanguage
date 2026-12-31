(ns solution)

(defn fruit-distribution
  "Given a string `s` that states the number of apples and oranges in a
  basket containing only apples, oranges and mangoes, and an integer `n`,
  the total number of fruits in the basket, returns the number of mangoes
  in the basket.

  Examples:
    (fruit-distribution \"5 apples and 6 oranges\" 19)    ;=> 8   ; 19 - 5 - 6
    (fruit-distribution \"0 apples and 1 oranges\" 3)     ;=> 2   ; 3 - 0 - 1
    (fruit-distribution \"2 apples and 3 oranges\" 100)   ;=> 95  ; 100 - 2 - 3
    (fruit-distribution \"100 apples and 1 oranges\" 120) ;=> 19  ; 120 - 100 - 1"
  [s n]
  (->> (re-seq #"\d+" s)
       (map parse-long)
       (reduce - n)))
