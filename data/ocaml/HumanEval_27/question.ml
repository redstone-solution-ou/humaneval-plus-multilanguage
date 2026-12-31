(** [flip_case s] is [s] with its lowercase characters converted to uppercase
    and its uppercase characters converted to lowercase. All the other
    characters are unchanged.

    [s] is encoded in UTF-8, and so is the result. A character is a Unicode
    code point, not a byte: non-ASCII letters are flipped too. The conversion
    follows the full, locale-independent Unicode case mappings:
    - one character can become several, for example "ß" becomes "SS";
    - titlecase characters, such as U+01C5, are unchanged;
    - a capital sigma "Σ" becomes "ς" at the end of a word, and "σ" elsewhere
      (the Final_Sigma condition of Unicode).

    {[
      flip_case "Hello" = "hELLO"
    ]} *)
let flip_case (s : string) : string =
  failwith "not implemented"
