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
is_prime(N) when N < 2 -> false;
is_prime(2) -> true;
is_prime(N) when N rem 2 =:= 0 -> false;
is_prime(N) -> no_odd_divisor(N, 3).

%% True if the odd number N has no odd divisor D with D * D =< N.
-spec no_odd_divisor(pos_integer(), pos_integer()) -> boolean().
no_odd_divisor(N, D) when D * D > N -> true;
no_odd_divisor(N, D) when N rem D =:= 0 -> false;
no_odd_divisor(N, D) -> no_odd_divisor(N, D + 2).
