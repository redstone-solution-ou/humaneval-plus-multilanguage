(** The result of {!split_words}: either the words of the text, or a number of
    letters when the text has no separator. *)
type split_result =
  | Words of string list
  | Count of int

(** [split_words txt] splits a string of words.

    - If [txt] contains whitespace, the result is [Words ws], where [ws] are
      the words of [txt] split on whitespace.
    - Otherwise, if [txt] contains a comma [','], the result is [Words ws],
      where [ws] are the words of [txt] split on commas.
    - Otherwise, the result is [Count n], where [n] is the number of lower-case
      letters of [txt] with an odd order in the alphabet: ['a'] has order 0,
      ['b'] has order 1, ... ['z'] has order 25.

    Examples:
    - [split_words "Hello world!" = Words ["Hello"; "world!"]]
    - [split_words "Hello,world!" = Words ["Hello"; "world!"]]
    - [split_words "abcdef" = Count 3] *)
let split_words (txt : string) : split_result =
  failwith "not implemented"
