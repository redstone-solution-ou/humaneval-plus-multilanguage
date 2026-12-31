(** [by_length arr] keeps the integers of [arr] that are between 1 and 9
    inclusive, sorts them, reverses the resulting list, and then replaces each
    digit by its corresponding name from
    "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".

    For example, with [arr = [2; 1; 1; 4; 5; 8; 2; 3]]:
    - sorted: [[1; 1; 2; 2; 3; 4; 5; 8]]
    - reversed: [[8; 5; 4; 3; 2; 2; 1; 1]]
    - result:
      [["Eight"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]]

    If the list is empty, the result is the empty list:
    [by_length [] = []].

    Any strange number in the list is ignored. With [arr = [1; -1; 55]]:
    - sorted: [[-1; 1; 55]]
    - reversed: [[55; 1; -1]]
    - result: [["One"]] *)
let by_length (arr : int list) : string list =
  failwith "not implemented"
