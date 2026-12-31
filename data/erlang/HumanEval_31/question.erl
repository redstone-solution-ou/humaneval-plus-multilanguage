-module(solution).
-export([is_prime/1]).

%% @doc Returns `true' if the given number is prime, and `false' otherwise.
%%
%% Examples:
%%
%% 1> solution:is_prime(6).
%% false
%% 2> solution:is_prime(101).
%% true
%% 3> solution:is_prime(11).
%% true
%% 4> solution:is_prime(13441).
%% true
%% 5> solution:is_prime(61).
%% true
%% 6> solution:is_prime(4).
%% false
%% 7> solution:is_prime(1).
%% false
-spec is_prime(integer()) -> boolean().
is_prime(_N) ->
    erlang:error(not_implemented).
