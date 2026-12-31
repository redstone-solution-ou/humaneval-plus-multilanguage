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
  failwith "not implemented"
