(* Number of code points of a UTF-8 string: count every byte that is not a
   continuation byte. *)
let utf8_length (s : string) : int =
  String.fold_left
    (fun n ch -> if Char.code ch land 0xC0 = 0x80 then n else n + 1)
    0 s

(** [sorted_list_sum words] removes the strings of odd length from [words] and
    returns the remaining strings in sorted order.

    The result is sorted by ascending length. Strings of the same length are
    sorted alphabetically (in the order of [String.compare]). The list may
    contain duplicates, and they are kept.

    The strings are encoded in UTF-8, and the length of a string is its number
    of Unicode characters (code points). For an ASCII string, this is
    [String.length].

    Examples:
    - [sorted_list_sum ["aa"; "a"; "aaa"]] returns [["aa"]]
    - [sorted_list_sum ["ab"; "a"; "aaa"; "cd"]] returns [["ab"; "cd"]] *)
let sorted_list_sum (words : string list) : string list =
  let compare_words a b =
    match Int.compare (utf8_length a) (utf8_length b) with
    | 0 -> String.compare a b
    | c -> c
  in
  words
  |> List.filter (fun w -> utf8_length w mod 2 = 0)
  |> List.sort compare_words
