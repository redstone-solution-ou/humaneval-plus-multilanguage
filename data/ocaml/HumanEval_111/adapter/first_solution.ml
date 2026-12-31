(* Number of occurrences of each distinct item of the list. *)
let count_items (items : string list) : (string, int) Hashtbl.t =
  let counts = Hashtbl.create 16 in
  List.iter
    (fun item ->
      let n = Option.value (Hashtbl.find_opt counts item) ~default:0 in
      Hashtbl.replace counts item (n + 1))
    items;
  counts

(** [histogram s] takes a string [s] of letters separated by single spaces, and
    returns an association list that maps each letter with the most repetitions
    to its number of occurrences. If several letters have the same highest
    count, all of them are returned.

    Each letter appears once in the result, and the order of the pairs does not
    matter. The result is [[]] when [s] has no letters.

    Strings are encoded in UTF-8 and the text may be non-ASCII: a letter is a
    Unicode code point, not a byte. Each letter is therefore returned as a
    [string] that holds the UTF-8 encoding of the code point.

    Examples:
    - [histogram "a b c"] returns [[("a", 1); ("b", 1); ("c", 1)]]
    - [histogram "a b b a"] returns [[("a", 2); ("b", 2)]]
    - [histogram "a b c a b"] returns [[("a", 2); ("b", 2)]]
    - [histogram "b b b b a"] returns [[("b", 4)]]
    - [histogram ""] returns [[]] *)
let histogram (s : string) : (string * int) list =
  let letters =
    String.split_on_char ' ' s |> List.filter (fun l -> l <> "")
  in
  let counts = count_items letters in
  let highest = Hashtbl.fold (fun _ n acc -> max n acc) counts 0 in
  Hashtbl.fold
    (fun letter n acc -> if n = highest then (letter, n) :: acc else acc)
    counts []
  |> List.sort compare
