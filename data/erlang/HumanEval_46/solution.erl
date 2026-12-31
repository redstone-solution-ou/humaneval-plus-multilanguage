-module(solution).
-export([fib4/1]).

-doc """
The Fib4 number sequence is a sequence similar to the Fibonacci sequence
that is defined as follows:

    fib4(0) -> 0
    fib4(1) -> 0
    fib4(2) -> 2
    fib4(3) -> 0
    fib4(N) -> fib4(N-1) + fib4(N-2) + fib4(N-3) + fib4(N-4)

Efficiently compute the N-th element of the Fib4 number sequence. Do not
recurse directly on the definition above: iterate instead, for example with
a fold or a tail-recursive loop.

## Examples

```erlang
1> solution:fib4(5).
4
2> solution:fib4(6).
8
3> solution:fib4(7).
14
```
""".
-spec fib4(N :: non_neg_integer()) -> non_neg_integer().
fib4(N) ->
    Step = fun(_, {A, B, C, D}) -> {B, C, D, A + B + C + D} end,
    {Result, _, _, _} = lists:foldl(Step, {0, 0, 2, 0}, lists:seq(1, N)),
    Result.
