(** [sum_squares lst] rounds each number of [lst] up to the nearest integer
    (its ceiling), and returns the sum of the squares of these integers.

    Examples:
    - [sum_squares [1.0; 2.0; 3.0]] is [14]
    - [sum_squares [1.0; 4.0; 9.0]] is [98]
    - [sum_squares [1.0; 3.0; 5.0; 7.0]] is [84]
    - [sum_squares [1.4; 4.2; 0.0]] is [29]
    - [sum_squares [-2.4; 1.0; 1.0]] is [6] *)
let sum_squares (lst : float list) : int =
  List.fold_left
    (fun acc x ->
      let n = int_of_float (ceil x) in
      acc + (n * n))
    0 lst
