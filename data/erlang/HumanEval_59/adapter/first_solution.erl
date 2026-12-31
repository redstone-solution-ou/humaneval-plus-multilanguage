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
    largest_prime_factor(N, 2).

%% Divides out the factors in increasing order: what remains when
%% Factor * Factor > N is the largest prime factor.
-spec largest_prime_factor(pos_integer(), pos_integer()) -> pos_integer().
largest_prime_factor(N, Factor) when Factor * Factor > N ->
    N;
largest_prime_factor(N, Factor) when N rem Factor =:= 0 ->
    largest_prime_factor(N div Factor, Factor);
largest_prime_factor(N, Factor) ->
    largest_prime_factor(N, Factor + 1).
