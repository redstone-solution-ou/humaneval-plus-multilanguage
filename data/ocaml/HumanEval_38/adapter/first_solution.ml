(** [encode_cyclic s] encodes [s] by splitting it into consecutive groups of
    three characters and cycling each group one position to the left. A final
    group of fewer than three characters is left unchanged.

    For example, [encode_cyclic "abcde" = "bcade"]. *)
let encode_cyclic (s : string) : string =
  let n = String.length s in
  let full = n - (n mod 3) in
  String.init n (fun i ->
      if i >= full then s.[i]
      else if i mod 3 = 2 then s.[i - 2]
      else s.[i + 1])

(** [decode_cyclic s] takes a string [s] that was encoded with
    [encode_cyclic] and returns the decoded string, so that
    [decode_cyclic (encode_cyclic t) = t] for every string [t].

    For example, [decode_cyclic "bcade" = "abcde"]. *)
let decode_cyclic (s : string) : string =
  let n = String.length s in
  let full = n - (n mod 3) in
  String.init n (fun i ->
      if i >= full then s.[i]
      else if i mod 3 = 0 then s.[i + 2]
      else s.[i - 1])
