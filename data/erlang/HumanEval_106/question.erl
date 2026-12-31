-module(solution).
-export([f/1]).

-doc """
Returns a list of `N` integers. The element at position `I` is the factorial
of `I` if `I` is even, or the sum of the numbers from 1 to `I` otherwise.
Positions start from 1.

The factorial of `I` is the product of the numbers from 1 to `I`
(1 * 2 * ... * I).

Example:

```
1> solution:f(5).
[1,2,6,24,15]
```
""".
-spec f(N :: non_neg_integer()) -> [pos_integer()].
f(_N) ->
    erlang:error(not_implemented).
