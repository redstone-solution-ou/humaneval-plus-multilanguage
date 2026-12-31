(** [pluck nodes] plucks one node from a branch of a tree, where [nodes] lists
    the non-negative integer values of the nodes of the branch.

    The plucked node is the node with the smallest even value. If several nodes
    have the same smallest even value, it is the one with the smallest index.

    The result is the list [[smallest_value; index]], where [index] is the
    0-based position of the plucked node in [nodes]. If there are no even values
    or if [nodes] is empty, the result is [[]].

    Example 1:
    {[
      pluck [4; 2; 3] = [2; 1]
    ]}
    2 is the smallest even value, and its smallest index is 1.

    Example 2:
    {[
      pluck [1; 2; 3] = [2; 1]
    ]}
    2 is the smallest even value, and its smallest index is 1.

    Example 3:
    {[
      pluck [] = []
    ]}

    Example 4:
    {[
      pluck [5; 0; 3; 0; 4; 2] = [0; 1]
    ]}
    0 is the smallest even value, but there are two zeros, so the first zero is
    chosen, which has the smallest index.

    Constraints:
    - [nodes] has at most 10000 elements
    - every value in [nodes] is greater than or equal to 0 *)
let pluck (nodes : int list) : int list =
  let rec go i best = function
    | [] -> best
    | x :: rest ->
      let best =
        if x mod 2 <> 0 then best
        else
          match best with
          | Some (value, _) when value <= x -> best
          | _ -> Some (x, i)
      in
      go (i + 1) best rest
  in
  match go 0 None nodes with
  | None -> []
  | Some (value, index) -> [value; index]
