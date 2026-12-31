-module(solution).
-export([largest_prime_factor/1]).

%% @doc Returns the largest prime factor of `N'.
%% Assume that `N > 1' and that `N' is not a prime.
%%
%% Examples:
%% ```
%% 1> solution:largest_prime_factor(13195).
%% 29
%% 2> solution:largest_prime_factor(2048).
%% 2
%% '''
-spec largest_prime_factor(N :: pos_integer()) -> pos_integer().
largest_prime_factor(N) ->
    erlang:error(not_implemented).
