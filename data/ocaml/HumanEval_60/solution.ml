(** [sum_to_n n] is the sum of the integers from [1] to [n].

    {[
      sum_to_n 30 = 465
      sum_to_n 100 = 5050
      sum_to_n 5 = 15
      sum_to_n 10 = 55
      sum_to_n 1 = 1
    ]} *)
let sum_to_n (n : int) : int =
  if n <= 0 then 0 else n * (n + 1) / 2
