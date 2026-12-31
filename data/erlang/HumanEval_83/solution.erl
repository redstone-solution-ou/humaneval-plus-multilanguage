-module(solution).
-export([starts_one_ends/1]).

%% @doc Given a positive integer `N', returns the count of the `N'-digit
%% positive integers that start or end with 1.
-spec starts_one_ends(N :: pos_integer()) -> pos_integer().
starts_one_ends(1) ->
    1;
starts_one_ends(N) when is_integer(N), N > 1 ->
    %% Start with 1: 10^(N-1). End with 1: 9 * 10^(N-2).
    %% Both: 10^(N-2). Total: 18 * 10^(N-2).
    18 * pow(10, N - 2).

%% Integer exponentiation by squaring.
-spec pow(integer(), non_neg_integer()) -> integer().
pow(_Base, 0) ->
    1;
pow(Base, Exp) when Exp rem 2 =:= 0 ->
    Half = pow(Base, Exp div 2),
    Half * Half;
pow(Base, Exp) ->
    Base * pow(Base, Exp - 1).
