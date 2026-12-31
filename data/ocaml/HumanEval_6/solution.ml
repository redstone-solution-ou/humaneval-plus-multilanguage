(* The deepest level of nesting in a single group. *)
let max_depth (group : string) : int =
  let _, deepest =
    String.fold_left
      (fun (depth, deepest) ch ->
        match ch with
        | '(' -> (depth + 1, max deepest (depth + 1))
        | ')' -> (depth - 1, deepest)
        | _ -> (depth, deepest))
      (0, 0) group
  in
  deepest

(** [parse_nested_parens paren_string] takes a string that represents multiple
    groups of nested parentheses separated by spaces. For each group, it
    returns the deepest level of nesting of parentheses.

    For example, [(()())] has a maximum of two levels of nesting, while
    [((()))] has three.

    {[
      parse_nested_parens "(()()) ((())) () ((())()())" = [2; 3; 1; 3]
    ]} *)
let parse_nested_parens (paren_string : string) : int list =
  String.split_on_char ' ' paren_string
  |> List.filter (fun group -> group <> "")
  |> List.map max_depth
