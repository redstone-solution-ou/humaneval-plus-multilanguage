let is_vowel = function
  | 'a' | 'e' | 'i' | 'o' | 'u' | 'A' | 'E' | 'I' | 'O' | 'U' -> true
  | _ -> false

(** [remove_vowels text] is [text] without its vowels
    (the letters a, e, i, o and u, in lowercase or uppercase).
    All the other characters are kept, in the same order.

    Examples:
    - [remove_vowels ""] is [""]
    - [remove_vowels "abcdef\nghijklm"] is ["bcdf\nghjklm"]
    - [remove_vowels "abcdef"] is ["bcdf"]
    - [remove_vowels "aaaaa"] is [""]
    - [remove_vowels "aaBAA"] is ["B"]
    - [remove_vowels "zbcd"] is ["zbcd"] *)
let remove_vowels (text : string) : string =
  String.to_seq text
  |> Seq.filter (fun c -> not (is_vowel c))
  |> String.of_seq
