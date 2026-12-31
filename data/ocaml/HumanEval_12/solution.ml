(* The number of Unicode code points of a UTF-8 string: each code point has
   exactly one byte that is not a continuation byte (0b10xxxxxx). *)
let utf8_length (s : string) : int =
  String.fold_left
    (fun n c -> if Char.code c land 0xC0 = 0x80 then n else n + 1)
    0 s

(** [longest strings] is the longest string of [strings], or [None] if the
    list is empty. If several strings have the same greatest length, the result
    is the first one of them.

    The strings are valid UTF-8 and can contain non-ASCII text. The length of a
    string is its number of characters, where a character is a Unicode code
    point, not a byte or a UTF-16 unit.

    Examples:
    - [longest [] = None]
    - [longest ["a"; "b"; "c"] = Some "a"]
    - [longest ["a"; "bb"; "ccc"] = Some "ccc"] *)
let longest (strings : string list) : string option =
  match strings with
  | [] -> None
  | first :: rest ->
    let best, _ =
      List.fold_left
        (fun (best, best_len) s ->
          let len = utf8_length s in
          if len > best_len then (s, len) else (best, best_len))
        (first, utf8_length first)
        rest
    in
    Some best
