-module(solution).
-export([car_race_collision/1]).

-doc """
Imagine a road that's a perfectly straight, infinitely long line.
`N` cars are driving left to right; simultaneously, a different set of `N`
cars are driving right to left. The two sets of cars start out being very far
from each other. All cars move at the same speed. Two cars are said to collide
when a car that's moving left to right hits a car that's moving right to left.
However, the cars are infinitely sturdy and strong; as a result, they continue
moving in their trajectory as if they did not collide.

Returns the number of such collisions.
""".
-spec car_race_collision(N :: non_neg_integer()) -> non_neg_integer().
car_race_collision(N) ->
    erlang:error(not_implemented).
