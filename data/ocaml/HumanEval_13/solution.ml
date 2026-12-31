(** [greatest_common_divisor a b] is the greatest common divisor of the two
    integers [a] and [b].

    {[
      greatest_common_divisor 3 5 = 1
      greatest_common_divisor 25 15 = 5
    ]} *)
let rec greatest_common_divisor (a : int) (b : int) : int =
  if b = 0 then abs a else greatest_common_divisor b (a mod b)
