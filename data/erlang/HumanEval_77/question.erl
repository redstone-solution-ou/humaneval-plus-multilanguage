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
    erlang:error(not_implemented).
