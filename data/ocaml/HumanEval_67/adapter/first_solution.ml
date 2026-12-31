(** [fruit_distribution s n] is the number of mango fruits in a basket that
    contains only apples, oranges and mangoes.

    The string [s] gives the number of apples and the number of oranges in the
    basket, in the form ["5 apples and 6 oranges"], and [n] is the total number
    of fruits in the basket.

    Examples:
    - [fruit_distribution "5 apples and 6 oranges" 19 = 8] (19 - 5 - 6)
    - [fruit_distribution "0 apples and 1 oranges" 3 = 2] (3 - 0 - 1)
    - [fruit_distribution "2 apples and 3 oranges" 100 = 95] (100 - 2 - 3)
    - [fruit_distribution "100 apples and 1 oranges" 120 = 19] (120 - 100 - 1) *)
let fruit_distribution (s : string) (n : int) : int =
  let is_number word =
    word <> "" && String.for_all (fun ch -> ch >= '0' && ch <= '9') word
  in
  String.split_on_char ' ' s
  |> List.filter is_number
  |> List.fold_left (fun rest word -> rest - int_of_string word) n
