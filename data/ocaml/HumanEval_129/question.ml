(** [min_path grid k] is the minimum path of length [k] in [grid].

    [grid] has N rows and N columns (N >= 2), and [k] is a positive integer.
    Each cell of the grid contains a value. Every integer in the range
    [1] to [N * N] inclusive appears exactly once on the cells of the grid.

    You have to find the minimum path of length [k] in the grid. You can start
    from any cell, and in each step you can move to any of the neighbor cells,
    in other words, you can go to cells which share an edge with your current
    cell.

    Please note that a path of length [k] means visiting exactly [k] cells (not
    necessarily distinct). You CANNOT go off the grid.

    A path A (of length [k]) is considered less than a path B (of length [k])
    if, after making the ordered lists of the values on the cells that A and B
    go through (call them [lst_a] and [lst_b]), [lst_a] is lexicographically
    less than [lst_b]. In other words, there exists an index i (1 <= i <= k)
    such that the i-th value of [lst_a] is less than the i-th value of [lst_b],
    and for any j (1 <= j < i) the j-th values of [lst_a] and [lst_b] are equal.

    It is guaranteed that the answer is unique. Return the ordered list of the
    values on the cells that the minimum path goes through.

    Examples:
    {[
      min_path [| [| 1; 2; 3 |]; [| 4; 5; 6 |]; [| 7; 8; 9 |] |] 3 = [1; 2; 1]
      min_path [| [| 5; 9; 3 |]; [| 4; 1; 6 |]; [| 7; 8; 2 |] |] 1 = [1]
    ]} *)
let min_path (grid : int array array) (k : int) : int list =
  failwith "not implemented"
