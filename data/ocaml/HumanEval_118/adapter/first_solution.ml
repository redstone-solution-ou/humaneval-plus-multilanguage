let is_vowel = function
  | 'a' | 'e' | 'i' | 'o' | 'u' | 'A' | 'E' | 'I' | 'O' | 'U' -> true
  | _ -> false

(** [get_closest_vowel word] is the vowel closest to the right end of [word]
    that stands between two consonants, as a one-character string. The search
    is case sensitive: the vowel is returned in the same case as in [word].

    Vowels at the beginning and at the end of [word] do not count. The result
    is the empty string [""] if no vowel meets the above condition.

    You may assume that [word] contains English letters only.

    Examples:
    - [get_closest_vowel "yogurt" = "u"]
    - [get_closest_vowel "FULL" = "U"]
    - [get_closest_vowel "quick" = ""]
    - [get_closest_vowel "ab" = ""] *)
let get_closest_vowel (word : string) : string =
  let rec search i =
    if i < 1 then ""
    else if
      is_vowel word.[i]
      && (not (is_vowel word.[i - 1]))
      && not (is_vowel word.[i + 1])
    then String.make 1 word.[i]
    else search (i - 1)
  in
  search (String.length word - 2)
