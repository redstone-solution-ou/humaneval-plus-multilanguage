-module(solution).
-export([move_one_ball/1]).

-doc """
Determines whether a list can be sorted by right shifts alone.

`Arr` is a list of N integers in random order. The only operation allowed on
it is the right shift, which may be performed any number of times (including
zero).

One right shift moves every element of the list by one position to the right,
and the last element becomes the head of the list.

Returns `true` if the list can be brought into non-decreasing order by
performing this operation, and `false` otherwise. Returns `true` for the empty
list.

Note: the elements of the list are guaranteed to be unique.

Examples:

```
1> solution:move_one_ball([3, 4, 5, 1, 2]).
true
```

Explanation: after 2 right shifts, the list is in non-decreasing order.

```
2> solution:move_one_ball([3, 5, 4, 1, 2]).
false
```

Explanation: no number of right shifts brings this list into non-decreasing
order.
""".
-spec move_one_ball(Arr :: [integer()]) -> boolean().
move_one_ball(Arr) ->
    erlang:error(not_implemented).
