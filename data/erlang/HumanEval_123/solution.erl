-module(solution).
-export([get_odd_collatz/1]).

-doc """
Given a positive integer `N`, returns a sorted list of the odd numbers in the
Collatz sequence of `N`.

The Collatz conjecture is a conjecture in mathematics that concerns a sequence
defined as follows: start with any positive integer `N`. Then each term is
obtained from the previous term as follows: if the previous term is even, the
next term is one half of the previous term. If the previous term is odd, the
next term is 3 times the previous term plus 1. The conjecture is that no matter
what the value of `N` is, the sequence will always reach 1.

Notes:

1. The Collatz sequence of 1 is `[1]`.
2. The returned list is sorted in increasing order.

For example, the Collatz sequence of 5 is `[5, 16, 8, 4, 2, 1]`, so its odd
numbers are only 1 and 5:

```
1> solution:get_odd_collatz(5).
[1,5]
```
""".
-spec get_odd_collatz(N :: pos_integer()) -> [pos_integer()].
get_odd_collatz(N) ->
    lists:sort(odd_terms(N)).

%% The odd terms of the Collatz sequence of N, in sequence order.
-spec odd_terms(pos_integer()) -> [pos_integer()].
odd_terms(1) ->
    [1];
odd_terms(N) when N rem 2 =:= 0 ->
    odd_terms(N div 2);
odd_terms(N) ->
    [N | odd_terms(3 * N + 1)].
