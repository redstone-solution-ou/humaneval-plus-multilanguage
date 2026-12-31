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
prime_length(_String) ->
    erlang:error(not_implemented).
