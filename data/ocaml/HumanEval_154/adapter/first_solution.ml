(* [contains s sub] is [true] if [sub] is a substring of [s]. *)
let contains (s : string) (sub : string) : bool =
  let n = String.length s and m = String.length sub in
  let rec go i = i + m <= n && (String.sub s i m = sub || go (i + 1)) in
  go 0

(** [cycpattern_check a b] is [true] if the word [b] or any of its rotations
    is a substring of the word [a], and [false] otherwise.

    Examples:
    - [cycpattern_check "abcd" "abd"] is [false]
    - [cycpattern_check "hello" "ell"] is [true]
    - [cycpattern_check "whassup" "psus"] is [false]
    - [cycpattern_check "abab" "baa"] is [true]
    - [cycpattern_check "efef" "eeff"] is [false]
    - [cycpattern_check "himenss" "simen"] is [true] *)
let cycpattern_check (a : string) (b : string) : bool =
  let len = String.length b in
  let doubled = b ^ b in
  let rec try_rotation i =
    contains a (String.sub doubled i len)
    || (i + 1 < len && try_rotation (i + 1))
  in
  try_rotation 0
