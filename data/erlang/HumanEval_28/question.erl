-module(solution).
-export([concatenate/1]).

%% @doc Concatenates a list of strings into a single string.
%%
%% A string is a list of Unicode code points: each character is one
%% code point, not a byte or a UTF-16 unit. The result is a flat list
%% of code points.
%%
%% Examples:
%%
%% ```
%% 1> solution:concatenate([]).
%% []
%% 2> solution:concatenate(["a", "b", "c"]).
%% "abc"
%% '''
-spec concatenate(Strings :: [string()]) -> string().
concatenate(Strings) ->
    erlang:error(not_implemented).
