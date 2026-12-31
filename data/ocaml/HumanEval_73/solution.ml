(** [smallest_change arr] is the minimum number of elements of [arr] that need
    to be changed to make the array palindromic. A palindromic array is an
    array that reads the same backwards and forwards. In one change, you can
    change one element to any other element.

    [arr] is not modified.

    For example:
    - [smallest_change [|1; 2; 3; 5; 4; 7; 9; 6|] = 4]
    - [smallest_change [|1; 2; 3; 4; 3; 2; 2|] = 1]
    - [smallest_change [|1; 2; 3; 2; 1|] = 0] *)
let smallest_change (arr : int array) : int =
  let rec count i j acc =
    if i >= j then acc
    else count (i + 1) (j - 1) (if arr.(i) <> arr.(j) then acc + 1 else acc)
  in
  count 0 (Array.length arr - 1) 0
