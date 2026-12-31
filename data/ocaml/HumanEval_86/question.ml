(** [anti_shuffle s] is the ordered version of [s]: every word of [s] is
    replaced by a new word whose characters are arranged in ascending order
    of their character code (the ASCII value, or the Unicode code point for a
    character outside ASCII; [s] is encoded in UTF-8).

    Words are separated by the space character [' ']. The order of the words
    and all the blank spaces of the sentence are kept.

    Examples:
    - [anti_shuffle "Hi"] returns ["Hi"]
    - [anti_shuffle "hello"] returns ["ehllo"]
    - [anti_shuffle "Hello World!!!"] returns ["Hello !!!Wdlor"] *)
let anti_shuffle (s : string) : string =
  failwith "not implemented"
