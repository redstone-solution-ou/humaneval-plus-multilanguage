(** [filter_by_substring strings substring] is the list of the elements of
    [strings] that contain [substring], in their original order. The empty
    string is a substring of every string.

    Examples:
    {[
      filter_by_substring [] "a" = []
      filter_by_substring ["abc"; "bacd"; "cde"; "array"] "a"
      = ["abc"; "bacd"; "array"]
    ]} *)
let filter_by_substring (strings : string list) (substring : string) : string list =
  failwith "not implemented"
