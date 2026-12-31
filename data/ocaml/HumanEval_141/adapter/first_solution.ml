let is_digit = function '0' .. '9' -> true | _ -> false

let is_latin_letter = function 'a' .. 'z' | 'A' .. 'Z' -> true | _ -> false

let count_digits s =
  String.fold_left (fun n ch -> if is_digit ch then n + 1 else n) 0 s

(** [file_name_check file_name] is ["Yes"] if [file_name] is a valid file name,
    and ["No"] otherwise.

    A file name is valid if and only if all the following conditions are met:
    - It contains at most three digits (['0'] to ['9']).
    - It contains exactly one dot ['.'].
    - The substring before the dot is not empty, and it starts with a letter of
      the Latin alphabet (['a'] to ['z'] or ['A'] to ['Z']).
    - The substring after the dot is one of ["txt"], ["exe"] and ["dll"].

    [file_name] is encoded in UTF-8 and may contain non-ASCII text. A character
    is a Unicode code point, not a byte. Only the ASCII digits and the ASCII
    letters listed above count as digits and letters.

    Examples:
    - [file_name_check "example.txt" = "Yes"]
    - [file_name_check "1example.dll" = "No"] (the name should start with a
      letter of the Latin alphabet) *)
let file_name_check (file_name : string) : string =
  match String.split_on_char '.' file_name with
  | [ stem; ("txt" | "exe" | "dll") ]
    when stem <> "" && is_latin_letter stem.[0] && count_digits file_name <= 3
    -> "Yes"
  | _ -> "No"
