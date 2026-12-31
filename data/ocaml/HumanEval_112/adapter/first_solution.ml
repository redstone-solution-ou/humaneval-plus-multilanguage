(* The Unicode code points of a UTF-8 string, in order. *)
let code_points (s : string) : Uchar.t list =
  let n = String.length s in
  let rec go i acc =
    if i >= n then List.rev acc
    else
      let d = String.get_utf_8_uchar s i in
      go (i + Uchar.utf_decode_length d) (Uchar.utf_decode_uchar d :: acc)
  in
  go 0 []

(** [reverse_delete s c] deletes from [s] every character that occurs in [c],
    then checks whether the resulting string is a palindrome.

    A string is a palindrome if it reads the same backward as forward; the
    empty string is a palindrome. Strings are encoded in UTF-8, and a character
    is a Unicode code point.

    Returns a pair of the resulting string and the outcome of the check.

    Examples:
    - [reverse_delete "abcde" "ae"] is [("bcd", false)]
    - [reverse_delete "abcdef" "b"] is [("acdef", false)]
    - [reverse_delete "abcdedcba" "ab"] is [("cdedc", true)] *)
let reverse_delete (s : string) (c : string) : string * bool =
  let deleted = code_points c in
  let kept =
    List.filter
      (fun u -> not (List.exists (Uchar.equal u) deleted))
      (code_points s)
  in
  let buf = Buffer.create (String.length s) in
  List.iter (Buffer.add_utf_8_uchar buf) kept;
  (Buffer.contents buf, List.equal Uchar.equal kept (List.rev kept))
