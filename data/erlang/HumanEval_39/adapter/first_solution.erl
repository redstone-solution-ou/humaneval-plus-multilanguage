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
prime_fib(N) ->
    prime_fib(N, 2, 3).

%% A and B are consecutive Fibonacci numbers; N primes are still to be found,
%% starting from A.
prime_fib(N, A, B) ->
    case is_prime(A) of
        true when N =:= 1 -> A;
        true -> prime_fib(N - 1, B, A + B);
        false -> prime_fib(N, B, A + B)
    end.

%% Miller-Rabin test. With these bases it is exact for all 64-bit integers.
is_prime(N) when N < 2 ->
    false;
is_prime(N) ->
    Bases = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37],
    case lists:member(N, Bases) of
        true ->
            true;
        false ->
            lists:all(fun(P) -> N rem P =/= 0 end, Bases) andalso
                begin
                    {D, S} = split(N - 1, 0),
                    lists:all(fun(A) -> passes(A, D, S, N) end, Bases)
                end
    end.

%% Writes a number as D * 2^S with D odd.
split(D, S) when D rem 2 =:= 0 -> split(D div 2, S + 1);
split(D, S) -> {D, S}.

passes(A, D, S, N) ->
    X = pow_mod(A, D, N, 1),
    X =:= 1 orelse reaches_minus_one(X, S, N).

reaches_minus_one(_X, 0, _N) -> false;
reaches_minus_one(X, _S, N) when X =:= N - 1 -> true;
reaches_minus_one(X, S, N) -> reaches_minus_one(X * X rem N, S - 1, N).

pow_mod(_Base, 0, _M, Acc) ->
    Acc;
pow_mod(Base, E, M, Acc) when E rem 2 =:= 1 ->
    pow_mod(Base * Base rem M, E div 2, M, Acc * Base rem M);
pow_mod(Base, E, M, Acc) ->
    pow_mod(Base * Base rem M, E div 2, M, Acc).
