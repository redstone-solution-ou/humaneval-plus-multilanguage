(** [reverse_delete s c] deletes from [s] every character that occurs in [c],
    then checks whether the resulting string is a palindrome.

    A string is a palindrome if it reads the same backward as forward; the
    empty string is a palindrome. Strings are encoded in UTF-8, and a character
    is a Unicode code point.

    Returns a pair of the resulting string and the outcome of the check.

    Examples:
    - [reverse_delete "abcde" "ae"] is [("bcd", false)]
    - [reverse_delete "abcdef" "b"] is [("acdef", false)]
    - [reverse_delete "abcdedcba" "ab"] is [("cdedc", true)] *)
let reverse_delete (s : string) (c : string) : string * bool =
  failwith "not implemented"
