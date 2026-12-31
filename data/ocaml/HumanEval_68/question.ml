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
  failwith "not implemented"
