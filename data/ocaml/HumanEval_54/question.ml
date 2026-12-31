(** [same_chars s0 s1] is [true] if the two words [s0] and [s1] have the same
    characters, regardless of their order and of how many times each one
    occurs. The strings are encoded in UTF-8.

    Examples:
    - [same_chars "eabcdzzzz" "dddzzzzzzzddeddabc"] is [true]
    - [same_chars "abcd" "dddddddabc"] is [true]
    - [same_chars "dddddddabc" "abcd"] is [true]
    - [same_chars "eabcd" "dddddddabc"] is [false]
    - [same_chars "abcd" "dddddddabce"] is [false]
    - [same_chars "eabcdzzzz" "dddzzzzzzzddddabc"] is [false] *)
let same_chars (s0 : string) (s1 : string) : bool =
  failwith "not implemented"
