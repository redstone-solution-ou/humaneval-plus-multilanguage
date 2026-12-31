(** [parse_nested_parens paren_string] takes a string that represents multiple
    groups of nested parentheses separated by spaces. For each group, it
    returns the deepest level of nesting of parentheses.

    For example, [(()())] has a maximum of two levels of nesting, while
    [((()))] has three.

    {[
      parse_nested_parens "(()()) ((())) () ((())()())" = [2; 3; 1; 3]
    ]} *)
let parse_nested_parens (paren_string : string) : int list =
  failwith "not implemented"
