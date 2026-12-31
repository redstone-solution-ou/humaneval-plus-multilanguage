(** [closest_integer value] takes a string [value] representing a number and
    returns the closest integer to it. If the number is equidistant from two
    integers, it is rounded away from zero.

    Examples:
    {[
      closest_integer "10" = 10
      closest_integer "15.3" = 15
    ]}

    Note: rounding away from zero means that if the given number is
    equidistant from two integers, the one to return is the one that is the
    farthest from zero. For example, [closest_integer "14.5"] should return
    [15] and [closest_integer "-14.5"] should return [-15]. *)
let closest_integer (value : string) : int =
  let s = String.trim value in
  let n = String.length s in
  let negative = n > 0 && s.[0] = '-' in
  let start = if n > 0 && (s.[0] = '-' || s.[0] = '+') then 1 else 0 in
  let body = String.sub s start (n - start) in
  let int_part, frac_part =
    match String.index_opt body '.' with
    | None -> (body, "")
    | Some i -> (String.sub body 0 i, String.sub body (i + 1) (String.length body - i - 1))
  in
  let all_digits t = String.for_all (fun ch -> ch >= '0' && ch <= '9') t in
  let exact =
    if body <> "" && body <> "." && all_digits int_part && all_digits frac_part then
      (* Plain decimal notation: round on the digits, without a float. *)
      match int_of_string_opt (if int_part = "" then "0" else int_part) with
      | Some magnitude ->
        let magnitude =
          if frac_part <> "" && frac_part.[0] >= '5' then magnitude + 1 else magnitude
        in
        Some (if negative then - magnitude else magnitude)
      | None -> None
    else None
  in
  match exact with
  | Some result -> result
  | None ->
    (* Other notations (an exponent, for example): Float.round rounds
       half-way cases away from zero. *)
    s |> float_of_string |> Float.round |> int_of_float
