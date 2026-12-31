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
  failwith "not implemented"
