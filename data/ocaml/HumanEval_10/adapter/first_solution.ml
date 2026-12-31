(* The characters of a UTF-8 string, each one as a string. *)
let utf_8_chars (s : string) : string array =
  let len = String.length s in
  let rec go i acc =
    if i >= len then Array.of_list (List.rev acc)
    else
      let n = Uchar.utf_decode_length (String.get_utf_8_uchar s i) in
      go (i + n) (String.sub s i n :: acc)
  in
  go 0 []

(** [make_palindrome s] is the shortest palindrome that begins with [s].

    The string [s] is encoded in UTF-8, and its characters are Unicode code
    points: a palindrome reads the same in both directions, character by
    character.

    The idea of the algorithm is simple:
    - Find the longest suffix of [s] that is a palindrome.
    - Append to [s] the reverse of the prefix that comes before this suffix.

    Examples:
    - [make_palindrome ""] is [""]
    - [make_palindrome "cat"] is ["catac"]
    - [make_palindrome "cata"] is ["catac"] *)
let make_palindrome (s : string) : string =
  let chars = utf_8_chars s in
  let last = Array.length chars - 1 in
  let rec is_palindrome i j =
    i >= j || (String.equal chars.(i) chars.(j) && is_palindrome (i + 1) (j - 1))
  in
  let rec suffix_start i =
    if is_palindrome i last then i else suffix_start (i + 1)
  in
  let k = suffix_start 0 in
  s ^ String.concat "" (List.init k (fun i -> chars.(k - 1 - i)))
