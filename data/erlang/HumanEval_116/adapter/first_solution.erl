-module(solution).
-export([sort_array/1]).

-doc """
Sorts a list of integers in ascending order of the number of ones in their
binary representation. Integers with the same number of ones are sorted by
their value, in ascending order.

For a negative integer, count the ones in the binary representation of its
absolute value.

Examples:

    1> solution:sort_array([1, 5, 2, 3, 4]).
    [1,2,4,3,5]
    2> solution:sort_array([-2, -3, -4, -5, -6]).
    [-4,-2,-6,-5,-3]
    3> solution:sort_array([1, 0, 2, 3, 4]).
    [0,1,2,4,3]
""".
-spec sort_array([integer()]) -> [integer()].
sort_array(Arr) ->
    Keyed = lists:sort([{count_ones(abs(X)), X} || X <- Arr]),
    [X || {_, X} <- Keyed].

-spec count_ones(non_neg_integer()) -> non_neg_integer().
count_ones(0) -> 0;
count_ones(N) -> (N band 1) + count_ones(N bsr 1).
