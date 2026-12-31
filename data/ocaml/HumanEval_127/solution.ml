let is_prime n =
  let rec no_divisor d = d * d > n || (n mod d <> 0 && no_divisor (d + 1)) in
  n >= 2 && no_divisor 2

(** [intersection interval1 interval2] is given two intervals, where each
    interval is a pair of integers. For example,
    [interval = (start, end) = (1, 2)].

    The given intervals are closed, which means that the interval
    [(start, end)] includes both [start] and [end]. For each given interval,
    it is assumed that its start is less than or equal to its end.

    Your task is to determine whether the length of the intersection of these
    two intervals is a prime number. For example, the intersection of the
    intervals [(1, 3)] and [(2, 4)] is [(2, 3)], whose length is 1, which is
    not a prime number.

    If the length of the intersection is a prime number, return ["YES"],
    otherwise return ["NO"]. If the two intervals don't intersect, return
    ["NO"].

    Examples:
    - [intersection (1, 2) (2, 3) = "NO"]
    - [intersection (-1, 1) (0, 4) = "NO"]
    - [intersection (-3, -1) (-5, 5) = "YES"] *)
let intersection (interval1 : int * int) (interval2 : int * int) : string =
  let (start1, end1) = interval1 and (start2, end2) = interval2 in
  let length = min end1 end2 - max start1 start2 in
  if is_prime length then "YES" else "NO"
