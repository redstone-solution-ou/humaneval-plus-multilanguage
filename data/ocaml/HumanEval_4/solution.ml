let mean (xs : float list) : float =
  List.fold_left ( +. ) 0.0 xs /. float_of_int (List.length xs)

(** [mean_absolute_deviation numbers] is the Mean Absolute Deviation of
    [numbers] around their mean.

    Mean Absolute Deviation is the average absolute difference between each
    element and a centerpoint (the mean in this case):
    MAD = average | x - x_mean |

    [numbers] is not empty.

    {[
      mean_absolute_deviation [1.0; 2.0; 3.0; 4.0] = 1.0
    ]} *)
let mean_absolute_deviation (numbers : float list) : float =
  let m = mean numbers in
  mean (List.map (fun x -> Float.abs (x -. m)) numbers)
