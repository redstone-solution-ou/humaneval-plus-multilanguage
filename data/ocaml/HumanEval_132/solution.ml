(** [is_nested s] takes a string [s] that contains only square brackets.
    It returns [true] if and only if there is a valid subsequence of brackets
    where at least one bracket in the subsequence is nested.

    Examples:
    - [is_nested "[[]]" = true]
    - [is_nested "[]]]]]]][[[[[]" = false]
    - [is_nested "[][]" = false]
    - [is_nested "[]" = false]
    - [is_nested "[[][]]" = true]
    - [is_nested "[[]][[" = true] *)
let is_nested (s : string) : bool =
  (* A nested valid subsequence exists exactly when "[[]]" is a subsequence
     of [s] (the brackets need not be adjacent): match it greedily. *)
  let pattern = "[[]]" in
  let matched =
    String.fold_left
      (fun k ch -> if k < String.length pattern && ch = pattern.[k] then k + 1 else k)
      0 s
  in
  matched = String.length pattern
