(** [choose_num x y] takes two positive integers [x] and [y] and returns the
    biggest even integer that is in the range [[x, y]], inclusive. If there is
    no such number, the function returns [-1].

    For example:
    - [choose_num 12 15 = 14]
    - [choose_num 13 12 = -1] *)
let choose_num (x : int) (y : int) : int =
  let candidate = if y mod 2 = 0 then y else y - 1 in
  if candidate >= x then candidate else -1
