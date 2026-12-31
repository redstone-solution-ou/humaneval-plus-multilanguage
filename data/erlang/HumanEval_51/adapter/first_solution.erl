-module(solution).
-export([remove_vowels/1]).

%% @doc Returns the string `Text' without its vowels
%% (`a', `e', `i', `o' and `u', in lower case or in upper case).
%%
%% Examples:
%%
%% ```
%% 1> solution:remove_vowels("").
%% []
%% 2> solution:remove_vowels("abcdef\nghijklm").
%% "bcdf\nghjklm"
%% 3> solution:remove_vowels("abcdef").
%% "bcdf"
%% 4> solution:remove_vowels("aaaaa").
%% []
%% 5> solution:remove_vowels("aaBAA").
%% "B"
%% 6> solution:remove_vowels("zbcd").
%% "zbcd"
%% '''
-spec remove_vowels(Text :: string()) -> string().
remove_vowels(Text) ->
    [C || C <- Text, not lists:member(C, "aeiouAEIOU")].
