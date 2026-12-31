-module(solution).
-export([intersection/2]).

-doc """
Determines whether the length of the intersection of two intervals is a
prime number.

Each interval is a pair of integers `{Start, End}`, for example `{1, 2}`.
The intervals are closed, which means that `{Start, End}` includes both
`Start` and `End`. For each given interval, it is assumed that `Start` is
less than or equal to `End`.

For example, the intersection of the intervals `{1, 3}` and `{2, 4}` is
`{2, 3}`. Its length is 1, which is not a prime number.

Returns the string `"YES"` if the length of the intersection is a prime
number, and `"NO"` otherwise. If the two intervals do not intersect,
returns `"NO"`.

## Examples

```erlang
1> solution:intersection({1, 2}, {2, 3}).
"NO"
2> solution:intersection({-1, 1}, {0, 4}).
"NO"
3> solution:intersection({-3, -1}, {-5, 5}).
"YES"
```
""".
-spec intersection(Interval1 :: {integer(), integer()}, Interval2 :: {integer(), integer()}) -> string().
intersection({Start1, End1}, {Start2, End2}) ->
    Length = min(End1, End2) - max(Start1, Start2),
    case is_prime(Length) of
        true -> "YES";
        false -> "NO"
    end.

-spec is_prime(integer()) -> boolean().
is_prime(N) when N < 2 -> false;
is_prime(2) -> true;
is_prime(N) when N rem 2 =:= 0 -> false;
is_prime(N) -> has_no_odd_divisor(N, 3).

-spec has_no_odd_divisor(pos_integer(), pos_integer()) -> boolean().
has_no_odd_divisor(N, D) when D * D > N -> true;
has_no_odd_divisor(N, D) when N rem D =:= 0 -> false;
has_no_odd_divisor(N, D) -> has_no_odd_divisor(N, D + 2).
