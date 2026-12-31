(** [longest strings] is the longest string of [strings], or [None] if the
    list is empty. If several strings have the same greatest length, the result
    is the first one of them.

    The strings are valid UTF-8 and can contain non-ASCII text. The length of a
    string is its number of characters, where a character is a Unicode code
    point, not a byte or a UTF-16 unit.

    Examples:
    - [longest [] = None]
    - [longest ["a"; "b"; "c"] = Some "a"]
    - [longest ["a"; "bb"; "ccc"] = Some "ccc"] *)
let longest (strings : string list) : string option =
  failwith "not implemented"
