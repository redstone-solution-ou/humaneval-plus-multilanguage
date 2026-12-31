-module(solution).

-export([sort_array/1]).

-doc """
Sorts a list of non-negative integers.

The order depends on the sum of the first and the last element of `List`:

- if the sum is odd, the result is in ascending order;
- if the sum is even, the result is in descending order.

The empty list gives the empty list.

## Examples

```erlang
1> solution:sort_array([]).
[]
2> solution:sort_array([5]).
[5]
3> solution:sort_array([2, 4, 3, 0, 1, 5]).
[0,1,2,3,4,5]
4> solution:sort_array([2, 4, 3, 0, 1, 5, 6]).
[6,5,4,3,2,1,0]
```
""".
-spec sort_array(List :: [non_neg_integer()]) -> [non_neg_integer()].
sort_array([]) ->
    [];
sort_array([First | _] = List) ->
    Sorted = lists:sort(List),
    case (First + lists:last(List)) rem 2 of
        1 -> Sorted;
        0 -> lists:reverse(Sorted)
    end.
