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
    {Ops1, Factors} = powers(Operators, Operands),
    {Ops2, Terms} = products(Ops1, Factors),
    sums(Ops2, Terms).

%% Evaluates every '**', from right to left.
powers([], [X]) ->
    {[], [X]};
powers(['**' | Ops], [X | Xs]) ->
    {RestOps, [Y | Ys]} = powers(Ops, Xs),
    {RestOps, [pow(X, Y) | Ys]};
powers([Op | Ops], [X | Xs]) ->
    {RestOps, Ys} = powers(Ops, Xs),
    {[Op | RestOps], [X | Ys]}.

%% Evaluates every '*' and '//', from left to right. The values are never
%% negative here, so div is the floor division.
products([], [X]) ->
    {[], [X]};
products(['*' | Ops], [X, Y | Rest]) ->
    products(Ops, [X * Y | Rest]);
products(['//' | Ops], [X, Y | Rest]) ->
    products(Ops, [X div Y | Rest]);
products([Op | Ops], [X | Xs]) ->
    {RestOps, Ys} = products(Ops, Xs),
    {[Op | RestOps], [X | Ys]}.

%% Evaluates every '+' and '-', from left to right.
sums([], [X]) ->
    X;
sums(['+' | Ops], [X, Y | Rest]) ->
    sums(Ops, [X + Y | Rest]);
sums(['-' | Ops], [X, Y | Rest]) ->
    sums(Ops, [X - Y | Rest]).

%% Integer exponentiation by squaring.
pow(_Base, 0) ->
    1;
pow(Base, 1) ->
    Base;
pow(Base, Exp) when Exp rem 2 =:= 0 ->
    pow(Base * Base, Exp div 2);
pow(Base, Exp) ->
    Base * pow(Base * Base, Exp div 2).
