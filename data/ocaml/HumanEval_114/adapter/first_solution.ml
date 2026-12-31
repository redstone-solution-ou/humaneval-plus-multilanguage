(** [min_sub_array_sum nums] is the minimum sum of any non-empty sub-array
    (contiguous slice) of [nums].

    [nums] contains at least one element.

    Examples:
    - [min_sub_array_sum [|2; 3; 4; 1; 2; 4|] = 1]
    - [min_sub_array_sum [|-1; -2; -3|] = -6] *)
let min_sub_array_sum (nums : int array) : int =
  if Array.length nums = 0 then
    invalid_arg "min_sub_array_sum: empty array"
  else begin
    (* [current] is the minimum sum of a sub-array that ends at index [i]. *)
    let current = ref nums.(0) in
    let best = ref nums.(0) in
    for i = 1 to Array.length nums - 1 do
      current := min nums.(i) (!current + nums.(i));
      best := min !best !current
    done;
    !best
  end
