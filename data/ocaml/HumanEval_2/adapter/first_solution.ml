(** A positive floating point number can be decomposed into an integer part
    (the largest integer not greater than the number) and a decimal part
    (the leftover part, always smaller than 1).

    [truncate_number number] returns the decimal part of [number].

    {[
      truncate_number 3.5 = 0.5
    ]} *)
let truncate_number (number : float) : float =
  number -. Float.floor number
