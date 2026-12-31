(* Number of Unicode code points in a UTF-8 string: count every byte that is
   not a continuation byte (0b10xxxxxx). *)
let utf8_length (s : string) : int =
  String.fold_left
    (fun n ch -> if Char.code ch land 0xC0 = 0x80 then n else n + 1)
    0 s

let total_length (lst : string list) : int =
  List.fold_left (fun n s -> n + utf8_length s) 0 lst

(** [total_match lst1 lst2] is whichever of the two lists of strings has the
    smaller total number of characters, summed over all of its strings.

    If the two lists have the same total number of characters, the result is
    [lst1].

    The strings are encoded in UTF-8. A character is a Unicode code point, not
    a byte: for example, ["é"] counts as one character.

    Examples:
    - [total_match [] [] = []]
    - [total_match ["hi"; "admin"] ["hI"; "Hi"] = ["hI"; "Hi"]]
    - [total_match ["hi"; "admin"] ["hi"; "hi"; "admin"; "project"]
       = ["hi"; "admin"]]
    - [total_match ["hi"; "admin"] ["hI"; "hi"; "hi"] = ["hI"; "hi"; "hi"]]
    - [total_match ["4"] ["1"; "2"; "3"; "4"; "5"] = ["4"]] *)
let total_match (lst1 : string list) (lst2 : string list) : string list =
  if total_length lst1 <= total_length lst2 then lst1 else lst2
