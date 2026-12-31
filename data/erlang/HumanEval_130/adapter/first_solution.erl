-module(solution).
-export([tri/1]).

-doc """
Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
in the last couple of centuries. However, what people don't know is the
Tribonacci sequence.

The Tribonacci sequence is defined by the recurrence:

    tri(1) = 3
    tri(n) = 1 + n / 2, if n is even.
    tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.

For example:

    tri(2) = 1 + (2 / 2) = 2
    tri(4) = 3
    tri(3) = tri(2) + tri(1) + tri(4)
           = 2 + 3 + 3 = 8

Given a non-negative integer `N`, return a list of the first `N + 1` numbers
of the Tribonacci sequence, as floats.

Examples:

    1> solution:tri(3).
    [1.0,3.0,2.0,8.0]
""".
-spec tri(N :: non_neg_integer()) -> [float()].
tri(N) ->
    terms(0, N, 0.0).

%% Terms I..N of the sequence. PrevOdd is the last term with an odd index.
terms(I, N, _PrevOdd) when I > N ->
    [];
terms(1, N, _PrevOdd) ->
    [3.0 | terms(2, N, 3.0)];
terms(I, N, PrevOdd) when I rem 2 =:= 0 ->
    [even_term(I) | terms(I + 1, N, PrevOdd)];
terms(I, N, PrevOdd) ->
    Term = even_term(I - 1) + PrevOdd + even_term(I + 1),
    [Term | terms(I + 1, N, Term)].

even_term(I) ->
    1 + I / 2.
