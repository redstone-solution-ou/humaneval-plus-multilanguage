(** [factorize n] is the list of the prime factors of [n], in order from
    smallest to largest. Each factor is listed as many times as it appears in
    the factorization, so the product of all the factors is equal to [n].

    {[
      factorize 8 = [2; 2; 2]
      factorize 25 = [5; 5]
      factorize 70 = [2; 5; 7]
    ]} *)
let factorize (n : int) : int list =
  let rec go n d acc =
    if n <= 1 then List.rev acc
    else if d > n / d then List.rev (n :: acc)
    else if n mod d = 0 then go (n / d) d (d :: acc)
    else go n (d + 1) acc
  in
  go n 2 []
