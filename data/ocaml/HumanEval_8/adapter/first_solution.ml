(** [sum_product numbers] is the pair [(sum, product)] of the sum and the
    product of all the integers in [numbers].

    The sum of the empty list is [0] and its product is [1].

    Examples:
    - [sum_product [] = (0, 1)]
    - [sum_product [1; 2; 3; 4] = (10, 24)] *)
let sum_product (numbers : int list) : int * int =
  List.fold_left
    (fun (sum, product) n -> (sum + n, product * n))
    (0, 1) numbers
