-module(solution).
-export([is_sorted/1]).

-doc """
Given a list of numbers, returns whether or not they are sorted in
ascending order. If the list has more than 1 duplicate of the same
number, returns `false`. Assume no negative numbers and only integers.

Examples:

    1> solution:is_sorted([5]).
    true
    2> solution:is_sorted([1, 2, 3, 4, 5]).
    true
    3> solution:is_sorted([1, 3, 2, 4, 5]).
    false
    4> solution:is_sorted([1, 2, 3, 4, 5, 6]).
    true
    5> solution:is_sorted([1, 2, 3, 4, 5, 6, 7]).
    true
    6> solution:is_sorted([1, 3, 2, 4, 5, 6, 7]).
    false
    7> solution:is_sorted([1, 2, 2, 3, 3, 4]).
    true
    8> solution:is_sorted([1, 2, 2, 2, 3, 4]).
    false
""".
-spec is_sorted([non_neg_integer()]) -> boolean().
is_sorted(Numbers) ->
    ascending(Numbers).

%% In an ascending list equal numbers are adjacent, so a number that
%% occurs more than twice shows up as three equal neighbours.
ascending([N, N, N | _]) -> false;
ascending([A, B | _]) when A > B -> false;
ascending([_ | Rest]) -> ascending(Rest);
ascending([]) -> true.
