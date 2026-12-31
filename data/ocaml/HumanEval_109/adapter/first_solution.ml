(* Number of positions where an element is greater than its successor, the
   successor of the last element being [first]. *)
let rec count_descents (first : int) (l : int list) : int =
  match l with
  | [] -> 0
  | [ last ] -> if last > first then 1 else 0
  | x :: (y :: _ as rest) ->
    (if x > y then 1 else 0) + count_descents first rest

(** We have a list [arr] of N integers, in random order. Determine whether it
    is possible to get a list sorted in non-decreasing order by performing the
    following operation on [arr] any number of times (possibly zero): a right
    shift.

    One right shift moves every element of the list by one position to the
    right. The last element of the list moves to the first position, i.e.
    index 0.

    Return [true] if the sorted list can be obtained in this way, and [false]
    otherwise. If the given list is empty, return [true].

    Note: the given list is guaranteed to have unique elements.

    Examples:

    [move_one_ball [3; 4; 5; 1; 2] = true]

    Explanation: by performing 2 right shifts, non-decreasing order can be
    achieved for the given list.

    [move_one_ball [3; 5; 4; 1; 2] = false]

    Explanation: it is not possible to get non-decreasing order for the given
    list by performing any number of right shifts. *)
let move_one_ball (arr : int list) : bool =
  match arr with
  | [] -> true
  | first :: _ -> count_descents first arr <= 1
