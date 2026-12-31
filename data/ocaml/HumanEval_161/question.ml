(** [solve s] swaps the case of every letter of [s]: lowercase letters become
    uppercase and uppercase letters become lowercase. All other characters are
    kept as they are. If [s] contains no letters at all, the result is [s]
    reversed.

    [s] is encoded in UTF-8, and so is the result. A character is a Unicode
    code point, not a byte: the reversal keeps each code point intact.
    A letter is any code point of the Unicode general categories L* (Lu, Ll,
    Lt, Lm, Lo), so non-ASCII letters count too. Each letter is converted on
    its own with the full Unicode case mappings, so one letter can become
    several (["ß"] becomes ["SS"]). Letters that are neither uppercase nor
    lowercase, such as ["中"], are unchanged, but they still count as letters.

    Examples:
    - [solve "1234" = "4321"]
    - [solve "ab" = "AB"]
    - [solve "#a@C" = "#A@c"] *)
let solve (s : string) : string =
  failwith "not implemented"
