-module(solution).
-export([all_prefixes/1]).

%% @doc Returns the list of all non-empty prefixes of String, from the
%% shortest to the longest.
%%
%% A string is a list of Unicode code points, and a character is one code
%% point (not a byte, a UTF-16 unit or a grapheme cluster).
%%
%% Examples:
%%
%% ```
%% 1> solution:all_prefixes("abc").
%% ["a","ab","abc"]
%% '''
-spec all_prefixes(string()) -> [string()].
all_prefixes(String) ->
    [lists:sublist(String, N) || N <- lists:seq(1, length(String))].
