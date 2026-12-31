(** [concatenate strings] is the concatenation of all the strings of the list
    [strings], in order, into a single string.

    The strings are UTF-8 encoded and may hold non-ASCII text: a character is a
    Unicode code point, not a byte. The result is UTF-8 encoded too, and holds
    the characters of the strings unchanged.

    Examples:
    - [concatenate [] = ""]
    - [concatenate ["a"; "b"; "c"] = "abc"] *)
let concatenate (strings : string list) : string =
  failwith "not implemented"
