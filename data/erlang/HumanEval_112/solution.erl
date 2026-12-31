-module(solution).
-export([reverse_delete/2]).

%% @doc Deletes from the string S every character that is equal to any
%% character in the string C, then checks whether the resulting string is a
%% palindrome.
%%
%% A string is called a palindrome if it reads the same backward as forward.
%%
%% Returns a tuple `{Result, IsPalindrome}' that contains the resulting string
%% and `true' or `false' for the check.
%%
%% Examples:
%%
%% ```
%% 1> solution:reverse_delete("abcde", "ae").
%% {"bcd",false}
%% 2> solution:reverse_delete("abcdef", "b").
%% {"acdef",false}
%% 3> solution:reverse_delete("abcdedcba", "ab").
%% {"cdedc",true}
%% '''
-spec reverse_delete(S :: string(), C :: string()) -> {string(), boolean()}.
reverse_delete(S, C) ->
    Result = [Char || Char <- S, not lists:member(Char, C)],
    {Result, Result =:= lists:reverse(Result)}.
