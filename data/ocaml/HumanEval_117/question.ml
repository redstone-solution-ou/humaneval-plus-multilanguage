(** [select_words s n] is the list of all the words of the string [s] that
    contain exactly [n] consonants, in the order in which they appear in [s].
    [n] is a natural number.

    If [s] is empty, the result is the empty list.

    You may assume that [s] contains only letters and spaces.

    Examples:
    {[
      select_words "Mary had a little lamb" 4 = ["little"]
      select_words "Mary had a little lamb" 3 = ["Mary"; "lamb"]
      select_words "simple white space" 2 = []
      select_words "Hello world" 4 = ["world"]
      select_words "Uncle sam" 3 = ["Uncle"]
    ]} *)
let select_words (s : string) (n : int) : string list =
  failwith "not implemented"
