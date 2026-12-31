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
    erlang:error(not_implemented).
