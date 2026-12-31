(** [can_arrange arr] is the largest index of an element of [arr] which is not
    greater than or equal to the element immediately preceding it. If no such
    element exists, the result is [-1]. The given array does not contain
    duplicate values.

    Examples:
    - [can_arrange [|1; 2; 4; 3; 5|] = 3]
    - [can_arrange [|1; 2; 3|] = -1] *)
let can_arrange (arr : int array) : int =
  let rec search i =
    if i <= 0 then -1
    else if arr.(i) < arr.(i - 1) then i
    else search (i - 1)
  in
  search (Array.length arr - 1)
