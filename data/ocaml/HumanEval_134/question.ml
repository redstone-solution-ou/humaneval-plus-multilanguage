(** [ends_with_single_letter txt] is [true] if the last character of [txt] is
    an alphabetical character (an ASCII letter, in either case) and is not
    part of a longer word, and [false] otherwise.

    Note: a "word" is a group of characters separated by spaces.

    Examples:
    - [ends_with_single_letter "apple pie"] is [false]
    - [ends_with_single_letter "apple pi e"] is [true]
    - [ends_with_single_letter "apple pi e "] is [false]
    - [ends_with_single_letter ""] is [false] *)
let ends_with_single_letter (txt : string) : bool =
  failwith "not implemented"
