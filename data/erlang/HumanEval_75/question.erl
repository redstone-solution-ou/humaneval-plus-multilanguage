-module(solution).
-export([is_multiply_prime/1]).

%% @doc Returns `true' if the given number is the product of 3 prime numbers,
%% and `false' otherwise.
%% `A' is known to be less than 100.
%%
%% Example:
%%
%% ```
%% 1> solution:is_multiply_prime(30).
%% true
%% '''
%%
%% 30 = 2 * 3 * 5
-spec is_multiply_prime(A :: integer()) -> boolean().
is_multiply_prime(A) ->
    erlang:error(not_implemented).
