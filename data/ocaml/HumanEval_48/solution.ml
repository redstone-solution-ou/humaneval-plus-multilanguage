(* The Unicode code points of a UTF-8 string, in reverse order. *)
let rev_code_points (s : string) : Uchar.t list =
  let n = String.length s in
  let rec go i acc =
    if i >= n then acc
    else
      let d = String.get_utf_8_uchar s i in
      go (i + Uchar.utf_decode_length d) (Uchar.utf_decode_uchar d :: acc)
  in
  go 0 []

(** [is_palindrome text] checks whether [text] is a palindrome, that is,
    whether it reads the same forwards and backwards.

    [text] is encoded in UTF-8, and its characters are Unicode code points,
    not bytes.

    Examples:
    - [is_palindrome "" = true]
    - [is_palindrome "aba" = true]
    - [is_palindrome "aaaaa" = true]
    - [is_palindrome "zbcd" = false] *)
let is_palindrome (text : string) : bool =
  let reversed = rev_code_points text in
  List.equal Uchar.equal reversed (List.rev reversed)
