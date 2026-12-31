-module(solution).
-export([greatest_common_divisor/2]).

%% @doc Returns the greatest common divisor of two integers A and B.
%%
%% Examples:
%%
%% 1> solution:greatest_common_divisor(3, 5).
%% 1
%% 2> solution:greatest_common_divisor(25, 15).
%% 5
-spec greatest_common_divisor(A :: integer(), B :: integer()) -> integer().
greatest_common_divisor(A, B) ->
    gcd(abs(A), abs(B)).

gcd(A, 0) ->
    A;
gcd(A, B) ->
    gcd(B, A rem B).
