let swap_case c =
  match c with
  | 'a' .. 'z' -> Char.uppercase_ascii c
  | 'A' .. 'Z' -> Char.lowercase_ascii c
  | _ -> c

let shift_vowel c =
  match c with
  | 'a' | 'e' | 'i' | 'o' | 'u' | 'A' | 'E' | 'I' | 'O' | 'U' ->
    Char.chr (Char.code c + 2)
  | _ -> c

(** [encode message] encodes [message] by swapping the case of every letter
    and replacing every vowel with the letter that appears 2 places after it
    in the English alphabet. Characters that are not letters, such as spaces,
    are left unchanged.

    You may assume that the words of the message contain only letters.

    Examples:
    {[
      encode "test" = "TGST"
      encode "This is a message" = "tHKS KS C MGSSCGG"
    ]} *)
let encode (message : string) : string =
  String.map (fun c -> shift_vowel (swap_case c)) message
