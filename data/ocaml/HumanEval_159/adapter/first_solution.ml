(** You are a hungry rabbit. You have already eaten a certain number of
    carrots, but you need to eat more carrots to complete the meals of the day.

    [eat number need remaining] is the pair [(total, left)], where [total] is
    the total number of carrots eaten after your meals, and [left] is the
    number of carrots left after your meals.

    If there are not enough remaining carrots, you eat all the remaining
    carrots, but you are still hungry.

    Parameters:
    - [number]: the number of carrots that you have already eaten.
    - [need]: the number of carrots that you still need to eat.
    - [remaining]: the number of carrots that remain in stock.

    Constraints:
    - [0 <= number <= 1000]
    - [0 <= need <= 1000]
    - [0 <= remaining <= 1000]

    Examples:
    - [eat 5 6 10 = (11, 4)]
    - [eat 4 8 9 = (12, 1)]
    - [eat 1 10 10 = (11, 0)]
    - [eat 2 11 5 = (7, 0)]

    Have fun :) *)
let eat (number : int) (need : int) (remaining : int) : int * int =
  let eaten = min need remaining in
  (number + eaten, remaining - eaten)
