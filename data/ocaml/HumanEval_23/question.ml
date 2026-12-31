(** [strlen s] is the length of [s], counted in characters.

    [s] is encoded in UTF-8, and a character is a Unicode code point, not a
    byte: ["\u{e9}"] is 2 bytes long but has length 1.

    {[
      strlen "" = 0
      strlen "abc" = 3
      strlen "h\u{e9}llo" = 5
    ]} *)
let strlen (s : string) : int =
  failwith "not implemented"
