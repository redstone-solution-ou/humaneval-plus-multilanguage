let is_prime n =
  let rec no_divisor_from d =
    d * d > n || (n mod d <> 0 && no_divisor_from (d + 1))
  in
  n >= 2 && no_divisor_from 2

(** [words_in_sentence sentence] is the string made of the words of [sentence]
    whose lengths are prime numbers, separated by single spaces.

    The words of [sentence] are separated by a space, and the words of the
    result are in the same order as in [sentence]. The result is the empty
    string if no word has a prime length.

    Examples:
    - [words_in_sentence "This is a test" = "is"]
    - [words_in_sentence "lets go for swimming" = "go for"]

    Constraints:
    - [1 <= String.length sentence <= 100]
    - [sentence] contains only letters and the spaces between the words. *)
let words_in_sentence (sentence : string) : string =
  sentence
  |> String.split_on_char ' '
  |> List.filter (fun word -> is_prime (String.length word))
  |> String.concat " "
