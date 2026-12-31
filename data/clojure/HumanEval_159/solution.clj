(ns solution)

(defn eat
  "You're a hungry rabbit, and you have already eaten a certain number of
  carrots, but now you need to eat more carrots to complete the day's meals.
  Return a vector of
  [total number of eaten carrots after your meals,
   number of carrots left after your meals].
  If there are not enough remaining carrots, you will eat all the remaining
  carrots, but will still be hungry.

  Examples:
    (eat 5 6 10)  ;=> [11 4]
    (eat 4 8 9)   ;=> [12 1]
    (eat 1 10 10) ;=> [11 0]
    (eat 2 11 5)  ;=> [7 0]

  Arguments (all integers):
    number    - the number of carrots that you have eaten
    need      - the number of carrots that you need to eat
    remaining - the number of carrots that are left in stock

  Constraints:
    0 <= number <= 1000
    0 <= need <= 1000
    0 <= remaining <= 1000

  Have fun :)"
  [number need remaining]
  (let [eaten (min need remaining)]
    [(+ number eaten) (- remaining eaten)]))
