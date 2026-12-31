(** [filter_by_prefix strings prefix] is the list of the elements of [strings]
    that start with [prefix], in their original order. Duplicates are kept, and
    every string starts with the empty prefix.

    The strings are valid UTF-8 and may hold non-ASCII text. A character is a
    Unicode code point, not a byte or a UTF-16 unit.

    Examples:
    - [filter_by_prefix [] "a"] is [[]]
    - [filter_by_prefix ["abc"; "bcd"; "cde"; "array"] "a"] is
      [["abc"; "array"]] *)
let filter_by_prefix (strings : string list) (prefix : string) : string list =
  failwith "not implemented"
