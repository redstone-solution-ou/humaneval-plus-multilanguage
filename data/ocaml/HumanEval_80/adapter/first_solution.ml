(** [is_happy s] checks whether the string [s] is happy.

    A string is happy if its length is at least 3 and every 3 consecutive
    letters are distinct.

    For example:
    - [is_happy "a"] is [false]
    - [is_happy "aa"] is [false]
    - [is_happy "abcd"] is [true]
    - [is_happy "aabb"] is [false]
    - [is_happy "adb"] is [true]
    - [is_happy "xyy"] is [false] *)
let is_happy (s : string) : bool =
  let n = String.length s in
  let rec go i =
    i + 2 >= n
    || (s.[i] <> s.[i + 1]
        && s.[i + 1] <> s.[i + 2]
        && s.[i] <> s.[i + 2]
        && go (i + 1))
  in
  n >= 3 && go 0
