(** [find_max words] is the word of [words] with the maximum number of unique
    characters. If several words have the maximum number of unique characters,
    it is the one that comes first in lexicographical order.

    The list [words] is not empty. The strings are encoded in UTF-8, and a
    character is a Unicode code point.

    Examples:
    - [find_max ["name"; "of"; "string"] = "string"]
    - [find_max ["name"; "enam"; "game"] = "enam"]
    - [find_max ["aaaaaaa"; "bb"; "cc"] = "aaaaaaa"] *)
let find_max (words : string list) : string =
  failwith "not implemented"
