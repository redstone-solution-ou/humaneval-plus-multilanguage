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
  failwith "not implemented"
