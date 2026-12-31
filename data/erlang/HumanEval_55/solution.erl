-module(solution).
-export([fib/1]).

-doc """
Returns the N-th Fibonacci number.

## Examples

```erlang
1> solution:fib(10).
55
2> solution:fib(1).
1
3> solution:fib(8).
21
```
""".
-spec fib(N :: non_neg_integer()) -> non_neg_integer().
fib(N) ->
    fib(N, 0, 1).

%% A and B are two consecutive Fibonacci numbers; N is the number of steps left.
-spec fib(non_neg_integer(), non_neg_integer(), pos_integer()) -> non_neg_integer().
fib(0, A, _B) ->
    A;
fib(N, A, B) when N > 0 ->
    fib(N - 1, B, A + B).
