(** [how_many_times s sub] is the number of times the substring [sub] occurs
    in the string [s]. Overlapping occurrences are counted.

    Examples:
    - [how_many_times "" "a"] is [0]
    - [how_many_times "aaa" "a"] is [3]
    - [how_many_times "aaaa" "aa"] is [3] *)
let how_many_times (s : string) (sub : string) : int =
  let n = String.length s and m = String.length sub in
  let rec matches_at i j =
    j = m || (s.[i + j] = sub.[j] && matches_at i (j + 1))
  in
  let rec count i acc =
    if i + m > n then acc
    else count (i + 1) (if matches_at i 0 then acc + 1 else acc)
  in
  count 0 0
