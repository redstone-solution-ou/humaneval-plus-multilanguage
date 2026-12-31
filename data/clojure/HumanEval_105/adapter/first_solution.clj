(ns solution)

(def ^:private digit-names
  {1 "One"
   2 "Two"
   3 "Three"
   4 "Four"
   5 "Five"
   6 "Six"
   7 "Seven"
   8 "Eight"
   9 "Nine"})

(defn by-length
  "Given a vector of integers, keep only the integers between 1 and 9
  inclusive, sort them in descending order, and return a vector with each digit
  replaced by its name: \"One\", \"Two\", \"Three\", \"Four\", \"Five\", \"Six\",
  \"Seven\", \"Eight\", \"Nine\".

  Integers outside the range 1 to 9 are ignored. An empty input gives an empty
  vector.

  Examples:
    (by-length [2 1 1 4 5 8 2 3])
    ;=> [\"Eight\" \"Five\" \"Four\" \"Three\" \"Two\" \"Two\" \"One\" \"One\"]
    (by-length [])
    ;=> []
    (by-length [1 -1 55])
    ;=> [\"One\"]"
  [arr]
  (->> arr
       (filter #(<= 1 % 9))
       (sort >)
       (mapv digit-names)))
