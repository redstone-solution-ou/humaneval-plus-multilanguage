-module(solution).
-export([is_equal_to_sum_even/1]).

%% @doc Evaluate whether the given number `N' can be written as the sum of
%% exactly 4 positive even numbers.
%%
%% Examples:
%%
%% ```
%% 1> solution:is_equal_to_sum_even(4).
%% false
%% 2> solution:is_equal_to_sum_even(6).
%% false
%% 3> solution:is_equal_to_sum_even(8).
%% true
%% '''
-spec is_equal_to_sum_even(N :: integer()) -> boolean().
is_equal_to_sum_even(N) ->
    erlang:error(not_implemented).
