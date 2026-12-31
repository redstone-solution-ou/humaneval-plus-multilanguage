-module(solution).
-export([is_palindrome/1]).

%% @doc Checks if the given string is a palindrome.
%%
%% Examples:
%%
%% 1> solution:is_palindrome("").
%% true
%% 2> solution:is_palindrome("aba").
%% true
%% 3> solution:is_palindrome("aaaaa").
%% true
%% 4> solution:is_palindrome("zbcd").
%% false
-spec is_palindrome(Text :: string()) -> boolean().
is_palindrome(_Text) ->
    erlang:error(not_implemented).
