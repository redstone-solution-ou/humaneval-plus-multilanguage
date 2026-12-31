(* A valid subsequence with a nested bracket exists if and only if "[[]]" is
   a subsequence of the string. [matches_from s pattern i j] is true when the
   rest of [pattern] from [j] is a subsequence of the rest of [s] from [i]. *)
let rec matches_from s pattern i j =
  if j = String.length pattern then true
  else if i = String.length s then false
  else if s.[i] = pattern.[j] then matches_from s pattern (i + 1) (j + 1)
  else matches_from s pattern (i + 1) j

(** [is_nested s] takes a string [s] that contains only square brackets.
    It returns [true] if and only if there is a valid subsequence of brackets
    where at least one bracket in the subsequence is nested.

    {[
      is_nested "[[]]" = true
      is_nested "[]]]]]]][[[[[]" = false
      is_nested "[][]" = false
      is_nested "[]" = false
      is_nested "[[][]]" = true
      is_nested "[[]][[" = true
    ]} *)
let is_nested (s : string) : bool =
  matches_from s "[[]]" 0 0
