-module(solution).
-export([multiply/2]).

%% @doc Returns the product of the unit digits of two integers.
%%
%% The sign of an integer does not affect its unit digit: the unit digit
%% of -15 is 5. The input is always valid.
%%
%% Examples:
%%
%% ```
%% 1> solution:multiply(148, 412).
%% 16
%% 2> solution:multiply(19, 28).
%% 72
%% 3> solution:multiply(2020, 1851).
%% 0
%% 4> solution:multiply(14, -15).
%% 20
%% '''
-spec multiply(A :: integer(), B :: integer()) -> non_neg_integer().
multiply(A, B) ->
    unit_digit(A) * unit_digit(B).

-spec unit_digit(integer()) -> 0..9.
unit_digit(N) ->
    abs(N) rem 10.
