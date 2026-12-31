(** [digit_sum s] is the sum of the ASCII codes of the uppercase letters
    (['A'] to ['Z']) of [s]. All the other characters are ignored.

    Examples:
    - [digit_sum "" = 0]
    - [digit_sum "abAB" = 131]
    - [digit_sum "abcCd" = 67]
    - [digit_sum "helloE" = 69]
    - [digit_sum "woArBld" = 131]
    - [digit_sum "aAaaaXa" = 153] *)
let digit_sum (s : string) : int =
  String.fold_left
    (fun acc c ->
      match c with
      | 'A' .. 'Z' -> acc + Char.code c
      | _ -> acc)
    0 s
