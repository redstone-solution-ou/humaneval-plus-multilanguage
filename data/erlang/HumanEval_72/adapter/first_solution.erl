-module(solution).
-export([will_it_fly/2]).

-doc """
Returns `true` if the object `Q` will fly, and `false` otherwise.

The object `Q` will fly if it is balanced (it is a palindromic list) and the
sum of its elements is less than or equal to the maximum possible weight `W`.

Examples:

```
1> solution:will_it_fly([1, 2], 5).
false
%% 1+2 is less than the maximum possible weight, but it's unbalanced.

2> solution:will_it_fly([3, 2, 3], 1).
false
%% It's balanced, but 3+2+3 is more than the maximum possible weight.

3> solution:will_it_fly([3, 2, 3], 9).
true
%% 3+2+3 is less than the maximum possible weight, and it's balanced.

4> solution:will_it_fly([3], 5).
true
%% 3 is less than the maximum possible weight, and it's balanced.
```
""".
-spec will_it_fly(Q :: [number()], W :: integer()) -> boolean().
will_it_fly(Q, W) ->
    lists:sum(Q) =< W andalso Q == lists:reverse(Q).
