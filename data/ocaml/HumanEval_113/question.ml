(** [odd_count lst] takes a list of strings, where each string consists only of
    digits, and returns a list of strings of the same length.

    The [i]-th element of the result is the sentence
    ["the number of odd elements in the string i of the input."] in which every
    letter ['i'] is replaced by the number of odd digits in the [i]-th string of
    [lst].

    Examples:

    {[
      odd_count ["1234567"]
      = ["the number of odd elements 4n the str4ng 4 of the 4nput."]

      odd_count ["3"; "11111111"]
      = ["the number of odd elements 1n the str1ng 1 of the 1nput.";
         "the number of odd elements 8n the str8ng 8 of the 8nput."]
    ]} *)
let odd_count (lst : string list) : string list =
  failwith "not implemented"
