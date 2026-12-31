-module(solution).
-export([is_cube/1]).

-doc """
Returns `true` if the integer `A` is the cube of some integer, and `false`
otherwise.

`A` may be negative and may be arbitrarily large. You may assume that the
input is always valid.

Examples:

```
1> solution:is_cube(1).
true
2> solution:is_cube(2).
false
3> solution:is_cube(-1).
true
4> solution:is_cube(64).
true
5> solution:is_cube(0).
true
6> solution:is_cube(180).
false
```
""".
-spec is_cube(A :: integer()) -> boolean().
is_cube(A) ->
    N = abs(A),
    search(N, 0, upper_bound(N, 1)).

%% Smallest power of two whose cube is at least N.
upper_bound(N, High) when High * High * High >= N ->
    High;
upper_bound(N, High) ->
    upper_bound(N, High * 2).

%% Binary search for an exact cube root of N in Low..High.
search(_N, Low, High) when Low > High ->
    false;
search(N, Low, High) ->
    Mid = (Low + High) div 2,
    Cube = Mid * Mid * Mid,
    if
        Cube =:= N -> true;
        Cube < N -> search(N, Mid + 1, High);
        true -> search(N, Low, Mid - 1)
    end.
