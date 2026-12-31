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
  failwith "not implemented"
