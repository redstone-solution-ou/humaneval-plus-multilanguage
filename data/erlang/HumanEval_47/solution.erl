-module(solution).
-export([median/1]).

-doc """
Returns the median of the elements of the non-empty list `Numbers`.

If the list has an odd number of elements, the result is the middle element
in sorted order, unchanged (an integer stays an integer). If it has an even
number of elements, the result is the mean of the two middle elements, as a
float.

```
1> solution:median([3, 1, 2, 4, 5]).
3
2> solution:median([-10, 4, 6, 1000, 10, 20]).
8.0
```
""".
-spec median(Numbers :: [number(), ...]) -> number().
median(Numbers) ->
    Sorted = lists:sort(Numbers),
    Length = length(Sorted),
    Half = Length div 2,
    case Length rem 2 of
        1 ->
            lists:nth(Half + 1, Sorted);
        0 ->
            [A, B | _] = lists:nthtail(Half - 1, Sorted),
            (A + B) / 2
    end.
