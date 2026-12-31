(* The UTF-8 characters of [w], each one as a string. *)
let utf8_chars (w : string) : string list =
  let len = String.length w in
  let rec go i acc =
    if i >= len then List.rev acc
    else
      let n = Uchar.utf_decode_length (String.get_utf_8_uchar w i) in
      go (i + n) (String.sub w i n :: acc)
  in
  go 0 []

(* The byte order of UTF-8 sequences is the order of their code points. *)
let sort_word (w : string) : string =
  utf8_chars w |> List.sort String.compare |> String.concat ""

(** [anti_shuffle s] is the ordered version of [s]: every word of [s] is
    replaced by a new word whose characters are arranged in ascending order
    of their character code (the ASCII value, or the Unicode code point for a
    character outside ASCII; [s] is encoded in UTF-8).

    Words are separated by the space character [' ']. The order of the words
    and all the blank spaces of the sentence are kept.

    Examples:
    - [anti_shuffle "Hi"] returns ["Hi"]
    - [anti_shuffle "hello"] returns ["ehllo"]
    - [anti_shuffle "Hello World!!!"] returns ["Hello !!!Wdlor"] *)
let anti_shuffle (s : string) : string =
  String.split_on_char ' ' s |> List.map sort_word |> String.concat " "
