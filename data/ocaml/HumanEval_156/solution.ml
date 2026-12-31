let numerals =
  [ (1000, "m"); (900, "cm"); (500, "d"); (400, "cd");
    (100, "c"); (90, "xc"); (50, "l"); (40, "xl");
    (10, "x"); (9, "ix"); (5, "v"); (4, "iv"); (1, "i") ]

(** [int_to_mini_roman number] is the roman numeral equivalent of the positive
    integer [number], in lowercase.

    Restrictions: [1 <= number <= 1000].

    Examples:
    - [int_to_mini_roman 19 = "xix"]
    - [int_to_mini_roman 152 = "clii"]
    - [int_to_mini_roman 426 = "cdxxvi"] *)
let int_to_mini_roman (number : int) : string =
  let buf = Buffer.create 16 in
  let rec go n = function
    | [] -> Buffer.contents buf
    | (value, symbol) :: _ as all when n >= value ->
      Buffer.add_string buf symbol;
      go (n - value) all
    | _ :: rest -> go n rest
  in
  go number numerals
