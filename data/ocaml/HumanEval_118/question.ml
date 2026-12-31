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
  failwith "not implemented"
