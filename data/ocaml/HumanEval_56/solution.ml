(** [correct_bracketing brackets] takes a string made of ['<'] and ['>'], and
    returns [true] if every opening bracket has a corresponding closing
    bracket, and [false] otherwise.

    Examples:
    - [correct_bracketing "<"] is [false]
    - [correct_bracketing "<>"] is [true]
    - [correct_bracketing "<<><>>"] is [true]
    - [correct_bracketing "><<>"] is [false] *)
let correct_bracketing (brackets : string) : bool =
  let n = String.length brackets in
  let rec go i depth =
    if depth < 0 then false
    else if i = n then depth = 0
    else
      match brackets.[i] with
      | '<' -> go (i + 1) (depth + 1)
      | '>' -> go (i + 1) (depth - 1)
      | _ -> go (i + 1) depth
  in
  go 0 0
