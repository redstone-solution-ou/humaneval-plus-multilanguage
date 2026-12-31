(** A dynamically typed value. *)
type value =
  | Null
  | Bool of bool
  | Int of int64
  | Float of float
  | String of string
  | List of value list
  | Dict of (value * value) list

(** [filter_integers values] keeps only the integers of [values], in their
    original order. Only the top-level [Int] values count: a [Bool] or a
    [Float] is not an integer, and the integers nested inside a [List] or a
    [Dict] are ignored.

    Examples:
    {[
      filter_integers [String "a"; Float 3.14; Int 5L]
      (* [5L] *)

      filter_integers [Int 1L; Int 2L; Int 3L; String "abc"; Dict []; List []]
      (* [1L; 2L; 3L] *)
    ]} *)
let filter_integers (values : value list) : int64 list =
  List.filter_map
    (function
      | Int n -> Some n
      | Null | Bool _ | Float _ | String _ | List _ | Dict _ -> None)
    values
