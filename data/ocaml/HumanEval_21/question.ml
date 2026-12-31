(** [rescale_to_unit numbers] applies a linear transform to [numbers] (a list
    of at least two elements), such that the smallest number becomes [0.] and
    the largest becomes [1.].

    {[
      rescale_to_unit [1.0; 2.0; 3.0; 4.0; 5.0]
      (* = [0.0; 0.25; 0.5; 0.75; 1.0] *)
    ]} *)
let rescale_to_unit (numbers : float list) : float list =
  failwith "not implemented"
