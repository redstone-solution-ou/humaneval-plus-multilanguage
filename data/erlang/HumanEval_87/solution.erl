-module(solution).
-export([get_row/2]).

-doc """
You are given two-dimensional data as a list of lists, which is similar to a
matrix; however, unlike in a matrix, each row may contain a different number
of columns.

Given `Lst` and an integer `X`, find the integers equal to `X` in the data and
return a list of tuples, `[{X1, Y1}, {X2, Y2}, ...]`, such that each tuple is
a coordinate `{Row, Column}`, with rows and columns numbered from 0.

Sort the coordinates by row in ascending order. Within the same row, sort the
coordinates by column in descending order.

Examples:

```
1> solution:get_row([
     [1, 2, 3, 4, 5, 6],
     [1, 2, 3, 4, 1, 6],
     [1, 2, 3, 4, 5, 1]
   ], 1).
[{0,0},{1,4},{1,0},{2,5},{2,0}]
2> solution:get_row([], 1).
[]
3> solution:get_row([[], [1], [1, 2, 3]], 3).
[{2,2}]
```
""".
-spec get_row(Lst :: [[integer()]], X :: integer()) -> [{non_neg_integer(), non_neg_integer()}].
get_row(Lst, X) ->
    [{R, C} || {R, Row} <- lists:enumerate(0, Lst),
               {C, Value} <- lists:reverse(lists:enumerate(0, Row)),
               Value =:= X].
