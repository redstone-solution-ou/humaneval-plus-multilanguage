(** [fix_spaces text] is [text] with its spaces replaced as follows:
    - each run of one or two consecutive spaces has every space replaced with
      an underscore;
    - each run of more than two consecutive spaces is replaced, as a whole,
      with a single ["-"].

    [text] is encoded in UTF-8 and may hold non-ASCII text. A character is a
    Unicode code point, not a byte or a UTF-16 unit. Only the space character
    U+0020 is a space here: every other character is kept unchanged.

    Examples:
    - [fix_spaces "Example" = "Example"]
    - [fix_spaces "Example 1" = "Example_1"]
    - [fix_spaces " Example 2" = "_Example_2"]
    - [fix_spaces " Example   3" = "_Example-3"] *)
let fix_spaces (text : string) : string =
  failwith "not implemented"
