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
  failwith "not implemented"
