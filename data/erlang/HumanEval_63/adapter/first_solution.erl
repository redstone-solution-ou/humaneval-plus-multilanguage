-module(solution).
-export([fibfib/1]).

-doc """
Returns the `N`-th element of the FibFib number sequence.

The FibFib number sequence is a sequence similar to the Fibonacci sequence
that is defined as follows:

    fibfib(0) =:= 0
    fibfib(1) =:= 0
    fibfib(2) =:= 1
    fibfib(N) =:= fibfib(N - 1) + fibfib(N - 2) + fibfib(N - 3)

The function must compute the `N`-th element efficiently.

Examples:

    1> solution:fibfib(1).
    0
    2> solution:fibfib(5).
    4
    3> solution:fibfib(8).
    24
""".
-spec fibfib(N :: non_neg_integer()) -> non_neg_integer().
fibfib(N) when is_integer(N), N >= 0 ->
    fibfib(N, 0, 0, 1).

%% A, B and C are three consecutive elements of the sequence.
fibfib(0, A, _B, _C) ->
    A;
fibfib(N, A, B, C) ->
    fibfib(N - 1, B, C, A + B + C).
