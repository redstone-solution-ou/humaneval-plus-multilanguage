(** You are given a rectangular grid of wells. Each row represents a single
    well, and each [1] in a row represents a single unit of water.
    Each well has a corresponding bucket that can be used to extract water
    from it, and all buckets have the same capacity.
    Your task is to use the buckets to empty the wells.

    [max_fill grid capacity] is the number of times you need to lower the
    buckets.

    Examples:
    - [max_fill [[0; 0; 1; 0]; [0; 1; 0; 0]; [1; 1; 1; 1]] 1 = 6]
    - [max_fill [[0; 0; 1; 1]; [0; 0; 0; 0]; [1; 1; 1; 1]; [0; 1; 1; 1]] 2 = 5]
    - [max_fill [[0; 0; 0]; [0; 0; 0]] 5 = 0]

    Constraints:
    - all wells have the same length
    - the number of wells is between 1 and 100
    - the length of each well is between 1 and 100
    - each element of a well is [0] or [1]
    - [1 <= capacity <= 10] *)
let max_fill (grid : int list list) (capacity : int) : int =
  List.fold_left
    (fun total well ->
      let water = List.fold_left ( + ) 0 well in
      total + ((water + capacity - 1) / capacity))
    0 grid
