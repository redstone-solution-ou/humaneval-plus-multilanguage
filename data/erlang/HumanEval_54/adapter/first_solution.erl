-module(solution).
-export([same_chars/2]).

%% @doc Check if two words have the same characters.
%%
%% The number of occurrences and the order of the characters do not matter:
%% only the set of distinct characters of each word counts.
%%
%% Examples:
%%
%% ```
%% 1> solution:same_chars("eabcdzzzz", "dddzzzzzzzddeddabc").
%% true
%% 2> solution:same_chars("abcd", "dddddddabc").
%% true
%% 3> solution:same_chars("dddddddabc", "abcd").
%% true
%% 4> solution:same_chars("eabcd", "dddddddabc").
%% false
%% 5> solution:same_chars("abcd", "dddddddabce").
%% false
%% 6> solution:same_chars("eabcdzzzz", "dddzzzzzzzddddabc").
%% false
%% '''
-spec same_chars(S0 :: string(), S1 :: string()) -> boolean().
same_chars(S0, S1) ->
    lists:usort(S0) =:= lists:usort(S1).
