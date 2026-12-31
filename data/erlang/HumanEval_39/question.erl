-module(solution).
-export([prime_fib/1]).

-doc """
Returns the `N`-th number that is both a Fibonacci number and a prime number.
`N` starts at 1.

Examples:

```
1> solution:prime_fib(1).
2
2> solution:prime_fib(2).
3
3> solution:prime_fib(3).
5
4> solution:prime_fib(4).
13
5> solution:prime_fib(5).
89
```
""".
-spec prime_fib(N :: pos_integer()) -> pos_integer().
prime_fib(_N) ->
    erlang:error(not_implemented).
