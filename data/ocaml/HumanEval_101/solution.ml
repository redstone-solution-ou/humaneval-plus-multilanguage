(* Commas and whitespace characters, given as Unicode code points. *)
let is_separator code =
  match code with
  | 0x2C | 0x20 | 0x85 | 0xA0 | 0x1680 | 0x2028 | 0x2029 | 0x202F | 0x205F
  | 0x3000 -> true
  | _ ->
    (code >= 0x09 && code <= 0x0D)
    || (code >= 0x1C && code <= 0x1F)
    || (code >= 0x2000 && code <= 0x200A)

(** [words_string s] splits [s] into words and returns the list of the words,
    in order. The words in [s] are separated by commas or spaces.

    Any run of commas and whitespace counts as a single separator, so the
    result never contains an empty string. Tabs, newlines and Unicode
    whitespace (in UTF-8) count as spaces. If [s] has no words, the result is
    [[]].

    For example:
    - [words_string "Hi, my name is John"] is
      [["Hi"; "my"; "name"; "is"; "John"]]
    - [words_string "One, two, three, four, five, six"] is
      [["One"; "two"; "three"; "four"; "five"; "six"]] *)
let words_string (s : string) : string list =
  let n = String.length s in
  let add_word start stop acc =
    if stop > start then String.sub s start (stop - start) :: acc else acc
  in
  let rec loop start i acc =
    if i >= n then List.rev (add_word start n acc)
    else
      let d = String.get_utf_8_uchar s i in
      let next = i + Uchar.utf_decode_length d in
      if is_separator (Uchar.to_int (Uchar.utf_decode_uchar d)) then
        loop next next (add_word start i acc)
      else loop start next acc
  in
  loop 0 0 []
