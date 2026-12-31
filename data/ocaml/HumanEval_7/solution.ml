(* [contains s sub] is [true] if and only if [sub] occurs in [s]. *)
let contains (s : string) (sub : string) : bool =
  let n = String.length s and m = String.length sub in
  let rec matches_at i j =
    j = m || (s.[i + j] = sub.[j] && matches_at i (j + 1))
  in
  let rec search i = i + m <= n && (matches_at i 0 || search (i + 1)) in
  search 0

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
  List.filter (fun s -> contains s substring) strings
