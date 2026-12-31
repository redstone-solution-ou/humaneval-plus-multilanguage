(** [sorted_list_sum words] removes the strings of odd length from [words] and
    returns the remaining strings in sorted order.

    The result is sorted by ascending length. Strings of the same length are
    sorted alphabetically (in the order of [String.compare]). The list may
    contain duplicates, and they are kept.

    The strings are encoded in UTF-8, and the length of a string is its number
    of Unicode characters (code points). For an ASCII string, this is
    [String.length].

    Examples:
    - [sorted_list_sum ["aa"; "a"; "aaa"]] returns [["aa"]]
    - [sorted_list_sum ["ab"; "a"; "aaa"; "cd"]] returns [["ab"; "cd"]] *)
let sorted_list_sum (words : string list) : string list =
  failwith "not implemented"
