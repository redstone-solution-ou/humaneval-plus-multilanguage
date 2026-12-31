module Uchar_set = Set.Make (Uchar)

(* The number of distinct code points of a UTF-8 string. *)
let count_unique s =
  let rec go i seen =
    if i >= String.length s then Uchar_set.cardinal seen
    else
      let d = String.get_utf_8_uchar s i in
      go
        (i + Uchar.utf_decode_length d)
        (Uchar_set.add (Uchar.utf_decode_uchar d) seen)
  in
  go 0 Uchar_set.empty

(** [find_max words] is the word of [words] with the maximum number of unique
    characters. If several words have the maximum number of unique characters,
    it is the one that comes first in lexicographical order.

    The list [words] is not empty. The strings are encoded in UTF-8, and a
    character is a Unicode code point.

    Examples:
    - [find_max ["name"; "of"; "string"] = "string"]
    - [find_max ["name"; "enam"; "game"] = "enam"]
    - [find_max ["aaaaaaa"; "bb"; "cc"] = "aaaaaaa"] *)
let find_max (words : string list) : string =
  match words with
  | [] -> invalid_arg "find_max: empty list"
  | first :: rest ->
    let better (best, best_count) word =
      let count = count_unique word in
      if count > best_count
         || (count = best_count && String.compare word best < 0)
      then (word, count)
      else (best, best_count)
    in
    fst (List.fold_left better (first, count_unique first) rest)
