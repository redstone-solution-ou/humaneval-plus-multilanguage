(** [all_prefixes s] is the list of all non-empty prefixes of [s], from the
    shortest to the longest.

    [s] is encoded in UTF-8. A character is a Unicode code point, not a byte:
    each prefix ends at a code point boundary, and is one code point longer
    than the previous one.

    {[
      all_prefixes "abc" = ["a"; "ab"; "abc"]
    ]} *)
let all_prefixes (s : string) : string list =
  failwith "not implemented"
