(* Number of code points of a UTF-8 string: every byte counts, except the
   continuation bytes (0b10xxxxxx). *)
let utf8_length (s : string) : int =
  String.fold_left
    (fun n ch -> if Char.code ch land 0xC0 = 0x80 then n else n + 1)
    0 s

let is_prime (n : int) : bool =
  let rec no_divisor_from d =
    d * d > n || (n mod d <> 0 && no_divisor_from (d + 1))
  in
  n >= 2 && no_divisor_from 2

(** [prime_length s] is [true] if the length of the string [s] is a prime
    number, and [false] otherwise.

    [s] is encoded in UTF-8, and its length is its number of Unicode
    characters (code points). For an ASCII string, this is the number of bytes.

    Examples:
    - [prime_length "Hello" = true]
    - [prime_length "abcdcba" = true]
    - [prime_length "kittens" = true]
    - [prime_length "orange" = false] *)
let prime_length (s : string) : bool =
  is_prime (utf8_length s)
