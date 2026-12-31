let is_upper_vowel = function
  | 'A' | 'E' | 'I' | 'O' | 'U' -> true
  | _ -> false

(* Continuation bytes of UTF-8 have the form 10xxxxxx. *)
let is_continuation c = Char.code c land 0xC0 = 0x80

(** [count_upper s] is the number of uppercase vowels (A, E, I, O, U) located
    at even indices of [s].

    Indices start at 0. [s] is encoded in UTF-8, and indices count characters
    (Unicode code points), which are the same as bytes for ASCII text.

    For example:
    - [count_upper "aBCdEf"] returns [1]
    - [count_upper "abcdefg"] returns [0]
    - [count_upper "dBBE"] returns [0] *)
let count_upper (s : string) : int =
  let step (index, count) c =
    if is_continuation c then (index, count)
    else if index mod 2 = 0 && is_upper_vowel c then (index + 1, count + 1)
    else (index + 1, count)
  in
  snd (String.fold_left step (0, 0) s)
