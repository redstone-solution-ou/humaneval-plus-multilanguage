(** [words_string s] splits [s] into words and returns the list of the words,
    in order. The words in [s] are separated by commas or spaces.

    Any run of commas and whitespace counts as a single separator, so the
    result never contains an empty string. Tabs, newlines and Unicode
    whitespace (in UTF-8) count as spaces. If [s] has no words, the result is
    [[]].

    For example:
    - [words_string "Hi, my name is John"] is
      [["Hi"; "my"; "name"; "is"; "John"]]
    - [words_string "One, two, three, four, five, six"] is
      [["One"; "two"; "three"; "four"; "five"; "six"]] *)
let words_string (s : string) : string list =
  failwith "not implemented"
