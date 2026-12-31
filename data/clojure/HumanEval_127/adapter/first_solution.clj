(ns solution)

(defn- prime?
  "Returns true if n is a prime number."
  [n]
  (let [n (long n)]
    (cond
      (< n 2) false
      (< n 4) true
      (even? n) false
      :else (loop [d 3]
              (cond
                (> (* d d) n) true
                (zero? (rem n d)) false
                :else (recur (+ d 2)))))))

(defn intersection
  "You are given two intervals, where each interval is a pair of integers.
  For example, interval = [start end] = [1 2].
  The given intervals are closed, which means that the interval [start end]
  includes both start and end.
  For each given interval, it is assumed that its start is less than or equal
  to its end.

  Your task is to determine whether the length of the intersection of these
  two intervals is a prime number.
  For example, the intersection of the intervals [1 3] and [2 4] is [2 3],
  whose length is 1, which is not a prime number.

  If the length of the intersection is a prime number, return \"YES\",
  otherwise return \"NO\".
  If the two intervals don't intersect, return \"NO\".

  Examples:
    (intersection [1 2] [2 3])    ;=> \"NO\"
    (intersection [-1 1] [0 4])   ;=> \"NO\"
    (intersection [-3 -1] [-5 5]) ;=> \"YES\""
  [interval1 interval2]
  (let [[start1 end1] interval1
        [start2 end2] interval2
        length (- (min end1 end2) (max start1 start2))]
    (if (prime? length) "YES" "NO")))
