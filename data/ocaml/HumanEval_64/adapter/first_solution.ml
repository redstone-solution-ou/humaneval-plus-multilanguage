let is_vowel (c : char) : bool =
  match c with
  | 'a' | 'e' | 'i' | 'o' | 'u' | 'A' | 'E' | 'I' | 'O' | 'U' -> true
  | _ -> false

(** [vowels_count s] is the number of vowels in the word [s].

    The vowels are 'a', 'e', 'i', 'o' and 'u', in lower case or in upper case.
    The letter 'y' (or 'Y') is also a vowel, but only when it is at the end of
    the word.

    Examples:
    - [vowels_count "abcde" = 2]
    - [vowels_count "ACEDY" = 3] *)
let vowels_count (s : string) : int =
  let count =
    String.fold_left (fun acc c -> if is_vowel c then acc + 1 else acc) 0 s
  in
  let n = String.length s in
  if n > 0 && Char.lowercase_ascii s.[n - 1] = 'y' then count + 1 else count
