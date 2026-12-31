-module(solution).
-export([strlen/1]).

%% @doc Returns the length of the given string.
%%
%% The string is a list of Unicode code points, and its length is the number
%% of code points (not of bytes, UTF-16 units or grapheme clusters).
%%
%% Examples:
%%
%% ```
%% 1> solution:strlen("").
%% 0
%% 2> solution:strlen("abc").
%% 3
%% '''
-spec strlen(String :: string()) -> non_neg_integer().
strlen(String) ->
    erlang:error(not_implemented).
