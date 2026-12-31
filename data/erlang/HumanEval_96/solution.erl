-module(solution).
-export([count_up_to/1]).

%% @doc Takes a non-negative integer `N' and returns a list of the first `N'
%% integers that are prime numbers and less than `N'.
%%
%% Examples:
%%
%% ```
%% 1> solution:count_up_to(5).
%% [2,3]
%% 2> solution:count_up_to(11).
%% [2,3,5,7]
%% 3> solution:count_up_to(0).
%% []
%% 4> solution:count_up_to(20).
%% [2,3,5,7,11,13,17,19]
%% 5> solution:count_up_to(1).
%% []
%% 6> solution:count_up_to(18).
%% [2,3,5,7,11,13,17]
%% '''
-spec count_up_to(N :: non_neg_integer()) -> [pos_integer()].
count_up_to(N) ->
    case N =< 2 of
        true -> [];
        false -> [X || X <- lists:seq(2, N - 1), is_prime(X, 2)]
    end.

%% Trial division by D, D + 1, ... up to the square root of X.
-spec is_prime(pos_integer(), pos_integer()) -> boolean().
is_prime(X, D) when D * D > X ->
    true;
is_prime(X, D) when X rem D =:= 0 ->
    false;
is_prime(X, D) ->
    is_prime(X, D + 1).
