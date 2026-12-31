(** [histogram s] takes a string [s] of letters separated by single spaces, and
    returns an association list that maps each letter with the most repetitions
    to its number of occurrences. If several letters have the same highest
    count, all of them are returned.

    Each letter appears once in the result, and the order of the pairs does not
    matter. The result is [[]] when [s] has no letters.

    Strings are encoded in UTF-8 and the text may be non-ASCII: a letter is a
    Unicode code point, not a byte. Each letter is therefore returned as a
    [string] that holds the UTF-8 encoding of the code point.

    Examples:
    - [histogram "a b c"] returns [[("a", 1); ("b", 1); ("c", 1)]]
    - [histogram "a b b a"] returns [[("a", 2); ("b", 2)]]
    - [histogram "a b c a b"] returns [[("a", 2); ("b", 2)]]
    - [histogram "b b b b a"] returns [[("b", 4)]]
    - [histogram ""] returns [[]] *)
let histogram (s : string) : (string * int) list =
  failwith "not implemented"
