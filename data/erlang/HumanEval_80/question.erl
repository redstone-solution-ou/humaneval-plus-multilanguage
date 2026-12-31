-module(solution).
-export([is_happy/1]).

%% @doc Checks whether the string S is happy.
%%
%% A string is happy if its length is at least 3 and every 3 consecutive
%% letters are distinct.
%%
%% For example:
%%
%% ```
%% 1> solution:is_happy("a").
%% false
%% 2> solution:is_happy("aa").
%% false
%% 3> solution:is_happy("abcd").
%% true
%% 4> solution:is_happy("aabb").
%% false
%% 5> solution:is_happy("adb").
%% true
%% 6> solution:is_happy("xyy").
%% false
%% '''
-spec is_happy(S :: string()) -> boolean().
is_happy(_S) ->
    erlang:error(not_implemented).
