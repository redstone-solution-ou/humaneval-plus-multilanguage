module Uchar_set = Set.Make (Uchar)

(* The set of the Unicode characters of a UTF-8 string. *)
let char_set (s : string) : Uchar_set.t =
  let n = String.length s in
  let rec loop i acc =
    if i >= n then acc
    else
      let d = String.get_utf_8_uchar s i in
      loop
        (i + Uchar.utf_decode_length d)
        (Uchar_set.add (Uchar.utf_decode_uchar d) acc)
  in
  loop 0 Uchar_set.empty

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
  Uchar_set.equal (char_set s0) (char_set s1)
