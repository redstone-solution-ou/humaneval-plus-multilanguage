-module(solution).
-export([prime_length/1]).

%% @doc Returns `true' if the length of `String' is a prime number,
%% and `false' otherwise.
%%
%% Examples:
%%
%% ```
%% 1> solution:prime_length("Hello").
%% true
%% 2> solution:prime_length("abcdcba").
%% true
%% 3> solution:prime_length("kittens").
%% true
%% 4> solution:prime_length("orange").
%% false
%% '''
-spec prime_length(String :: string()) -> boolean().
prime_length(String) ->
    is_prime(length(String)).

is_prime(N) when N < 2 ->
    false;
is_prime(N) ->
    has_no_divisor(N, 2).

has_no_divisor(N, D) when D * D > N ->
    true;
has_no_divisor(N, D) when N rem D =:= 0 ->
    false;
has_no_divisor(N, D) ->
    has_no_divisor(N, D + 1).
