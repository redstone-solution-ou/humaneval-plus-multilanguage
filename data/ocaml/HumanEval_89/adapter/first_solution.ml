let shift = 2 * 2

let rotate c =
  match c with
  | 'a' .. 'z' ->
    let base = Char.code 'a' in
    Char.chr (base + ((Char.code c - base + shift) mod 26))
  | _ -> c

(** [encrypt s] is [s] encrypted with the alphabet being rotated.
    The alphabet is rotated in such a way that each letter shifts down by
    two multiplied by two places, wrapping around after ['z'].
    Only the lowercase letters ['a'] to ['z'] are shifted; every other
    character is left unchanged.

    For example:
    - [encrypt "hi"] returns ["lm"]
    - [encrypt "asdfghjkl"] returns ["ewhjklnop"]
    - [encrypt "gf"] returns ["kj"]
    - [encrypt "et"] returns ["ix"] *)
let encrypt (s : string) : string =
  String.map rotate s
