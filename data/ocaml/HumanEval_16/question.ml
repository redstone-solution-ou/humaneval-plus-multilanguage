(** [count_distinct_characters s] is the number of distinct characters in [s],
    regardless of case.

    [s] is encoded in UTF-8. A character is a Unicode code point, not a byte.
    Case is ignored for non-ASCII letters too: the result is the number of
    distinct code points in the lowercase form of [s], given by the full
    Unicode lowercase mapping. In that mapping, U+0130 becomes the two code
    points U+0069 U+0307, and a capital sigma U+03A3 becomes the final sigma
    U+03C2 at the end of a word, and U+03C3 elsewhere. No other normalization
    is applied.

    Examples:
    - [count_distinct_characters "xyzXYZ" = 3]
    - [count_distinct_characters "Jerry" = 4] *)
let count_distinct_characters (s : string) : int =
  failwith "not implemented"
