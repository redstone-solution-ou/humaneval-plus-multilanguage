-module(solution).
-export([modp/2]).

%% @doc Return 2^N modulo P (be aware of numerics: N can be large, so
%% avoid computing the full power 2^N).
%%
%% Examples:
%%
%% 1> solution:modp(3, 5).
%% 3
%% 2> solution:modp(1101, 101).
%% 2
%% 3> solution:modp(0, 101).
%% 1
%% 4> solution:modp(3, 11).
%% 8
%% 5> solution:modp(100, 101).
%% 1
-spec modp(N :: non_neg_integer(), P :: pos_integer()) -> non_neg_integer().
modp(N, P) ->
    pow_mod(2 rem P, N, P, 1 rem P).

%% Modular exponentiation by repeated squaring.
pow_mod(_Base, 0, _P, Acc) ->
    Acc;
pow_mod(Base, N, P, Acc) when N band 1 =:= 1 ->
    pow_mod(Base * Base rem P, N bsr 1, P, Acc * Base rem P);
pow_mod(Base, N, P, Acc) ->
    pow_mod(Base * Base rem P, N bsr 1, P, Acc).
