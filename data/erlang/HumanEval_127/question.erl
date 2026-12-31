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
    erlang:error(not_implemented).
