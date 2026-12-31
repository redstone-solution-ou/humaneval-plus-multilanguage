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
    A > 1 andalso count_prime_factors(A, 2, 0) =:= 3.

%% Counts the prime factors of N with multiplicity, by trial division from P.
-spec count_prime_factors(pos_integer(), pos_integer(), non_neg_integer()) ->
    non_neg_integer().
count_prime_factors(1, _P, Count) ->
    Count;
count_prime_factors(N, P, Count) when P * P > N ->
    Count + 1;
count_prime_factors(N, P, Count) when N rem P =:= 0 ->
    count_prime_factors(N div P, P, Count + 1);
count_prime_factors(N, P, Count) ->
    count_prime_factors(N, P + 1, Count).
