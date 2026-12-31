(* A string is balanced when the depth never goes below zero and ends at
   zero. *)
let is_balanced s =
  let n = String.length s in
  let rec go i depth =
    if depth < 0 then false
    else if i = n then depth = 0
    else go (i + 1) (if s.[i] = '(' then depth + 1 else depth - 1)
  in
  go 0 0

(** [match_parens (a, b)] checks whether the two strings [a] and [b], which
    both consist only of open parentheses ['('] and close parentheses [')'],
    can be concatenated in some order so that the resulting string is good.

    A string is good if and only if all its parentheses are balanced. For
    example, the string ["(())()"] is good, while the string ["())"] is not.

    Returns ["Yes"] if there is a way to make a good string, and ["No"]
    otherwise.

    Examples:
    - [match_parens ("()(", ")") = "Yes"]
    - [match_parens (")", ")") = "No"] *)
let match_parens ((a, b) : string * string) : string =
  if is_balanced (a ^ b) || is_balanced (b ^ a) then "Yes" else "No"
