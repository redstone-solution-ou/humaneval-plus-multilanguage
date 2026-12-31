(** [encode_shift s] is [s] encoded by shifting every character by 5 in the
    alphabet.

    [s] is a UTF-8 string, and a character is a Unicode code point, not a byte.
    Each character with code point [c] becomes the lowercase letter at position
    [(c + 5 - 97) mod 26] of the alphabet, where 97 is the code of the letter a,
    position 0 is the letter a, and the modulo is always in the range 0 to 25. *)
let encode_shift (s : string) : string =
  let n = String.length s in
  let buf = Buffer.create n in
  let rec go i =
    if i < n then begin
      let d = String.get_utf_8_uchar s i in
      let code = Uchar.to_int (Uchar.utf_decode_uchar d) in
      let pos = (((code + 5 - Char.code 'a') mod 26) + 26) mod 26 in
      Buffer.add_char buf (Char.chr (pos + Char.code 'a'));
      go (i + Uchar.utf_decode_length d)
    end
  in
  go 0;
  Buffer.contents buf

(** [decode_shift s] takes as input a string encoded with [encode_shift], and
    returns the decoded string: every character is shifted back by 5 in the
    alphabet.

    [s] is a UTF-8 string, and a character is a Unicode code point, not a byte
    or a UTF-16 unit. The input can also hold characters that are not lowercase
    letters, including non-ASCII ones. The same rule applies to all of them: each
    character with code point [c] becomes exactly one lowercase letter, the one
    at position [(c - 5 - 97) mod 26] of the alphabet, where 97 is the code of
    the letter a, position 0 is the letter a, and the modulo is always in the
    range 0 to 25.

    Examples:
    - [decode_shift "fghij" = "abcde"]
    - [decode_shift "clknfxdnox" = "xgfiasyijs"]
    - [decode_shift (encode_shift "hello") = "hello"] *)
let decode_shift (s : string) : string =
  let n = String.length s in
  let buf = Buffer.create n in
  let rec go i =
    if i < n then begin
      let d = String.get_utf_8_uchar s i in
      let code = Uchar.to_int (Uchar.utf_decode_uchar d) in
      let pos = (((code - 5 - Char.code 'a') mod 26) + 26) mod 26 in
      Buffer.add_char buf (Char.chr (pos + Char.code 'a'));
      go (i + Uchar.utf_decode_length d)
    end
  in
  go 0;
  Buffer.contents buf
