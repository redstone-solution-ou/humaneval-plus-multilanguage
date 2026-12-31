-module(solution).
-export([do_algebra/2]).
-export_type([operator/0]).

-type operator() :: '+' | '-' | '*' | '//' | '**'.

-doc """
Builds an algebraic expression from a list of operators and a list of
integers, and returns the value of this expression.

The operators are placed, in order, between the consecutive operands. The
expression follows the usual algebraic rules of precedence, and exponentiation
is right-associative.

The basic algebra operations are these atoms:

- `'+'`: addition
- `'-'`: subtraction
- `'*'`: multiplication
- `'//'`: floor division
- `'**'`: exponentiation

Example:

```
1> solution:do_algebra(['+', '*', '-'], [2, 3, 4, 5]).
9
```

The result is 9 because 2 + 3 * 4 - 5 = 9.

Notes:

- The length of `Operators` is equal to the length of `Operands` minus one.
- `Operands` is a list of non-negative integers.
- `Operators` has at least one operator, and `Operands` has at least two
  operands.
""".
-spec do_algebra(Operators :: [operator()], Operands :: [non_neg_integer()]) -> integer().
do_algebra(Operators, Operands) ->
    erlang:error(not_implemented).
