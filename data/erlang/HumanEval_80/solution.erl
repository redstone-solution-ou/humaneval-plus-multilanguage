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
is_happy([_, _, _ | _] = S) ->
    all_distinct(S);
is_happy(_) ->
    false.

%% Checks that every window of 3 consecutive characters has distinct characters.
all_distinct([A, B, C | Rest]) ->
    A =/= B andalso A =/= C andalso B =/= C andalso all_distinct([B, C | Rest]);
all_distinct(_) ->
    true.
