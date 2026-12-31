(** [file_name_check file_name] is ["Yes"] if [file_name] is a valid file name,
    and ["No"] otherwise.

    A file name is valid if and only if all the following conditions are met:
    - It contains at most three digits (['0'] to ['9']).
    - It contains exactly one dot ['.'].
    - The substring before the dot is not empty, and it starts with a letter of
      the Latin alphabet (['a'] to ['z'] and ['A'] to ['Z']).
    - The substring after the dot is one of ["txt"], ["exe"] and ["dll"].

    [file_name] is encoded in UTF-8 and may contain non-ASCII text. A character
    is a Unicode code point, not a byte.

    Examples:
    - [file_name_check "example.txt" = "Yes"]
    - [file_name_check "1example.dll" = "No"] (the name should start with a
      letter of the Latin alphabet) *)
let file_name_check (file_name : string) : string =
  failwith "not implemented"
