(** [separate_paren_groups paren_string] splits a string made of several
    groups of nested parentheses into the list of those groups, in order.

    Each group is balanced (every opening parenthesis is properly closed) and
    the groups are not nested within each other. Spaces in the input string are
    ignored.

    {[
      separate_paren_groups "( ) (( )) (( )( ))"
      = ["()"; "(())"; "(()())"]
    ]} *)
let separate_paren_groups (paren_string : string) : string list =
  let buf = Buffer.create 16 in
  let step (depth, groups) ch =
    match ch with
    | '(' ->
      Buffer.add_char buf ch;
      (depth + 1, groups)
    | ')' ->
      Buffer.add_char buf ch;
      if depth = 1 then begin
        let group = Buffer.contents buf in
        Buffer.clear buf;
        (0, group :: groups)
      end
      else (depth - 1, groups)
    | _ -> (depth, groups)
  in
  let _, groups = String.fold_left step (0, []) paren_string in
  List.rev groups
