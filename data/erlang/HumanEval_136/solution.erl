-module(solution).
-export([largest_smallest_integers/1]).

-doc """
Returns a tuple `{A, B}`, where `A` is the largest of the negative integers
and `B` is the smallest of the positive integers in `List`.

If there are no negative or no positive integers, the corresponding element
is the atom `undefined`.

Examples:

```
1> solution:largest_smallest_integers([2, 4, 1, 3, 5, 7]).
{undefined,1}
2> solution:largest_smallest_integers([]).
{undefined,undefined}
3> solution:largest_smallest_integers([0]).
{undefined,undefined}
```
""".
-spec largest_smallest_integers(List :: [integer()]) ->
    {integer() | undefined, integer() | undefined}.
largest_smallest_integers(List) ->
    {max_or_undefined([X || X <- List, X < 0]),
     min_or_undefined([X || X <- List, X > 0])}.

max_or_undefined([]) -> undefined;
max_or_undefined(Xs) -> lists:max(Xs).

min_or_undefined([]) -> undefined;
min_or_undefined(Xs) -> lists:min(Xs).
