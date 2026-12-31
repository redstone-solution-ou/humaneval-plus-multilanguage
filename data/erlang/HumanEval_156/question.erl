-module(solution).
-export([int_to_mini_roman/1]).

%% @doc Given a positive integer, returns its Roman numeral equivalent
%% as a lowercase string.
%%
%% Restrictions: 1 =< Number =< 1000
%%
%% Examples:
%%
%% ```
%% 1> solution:int_to_mini_roman(19).
%% "xix"
%% 2> solution:int_to_mini_roman(152).
%% "clii"
%% 3> solution:int_to_mini_roman(426).
%% "cdxxvi"
%% '''
-spec int_to_mini_roman(Number :: 1..1000) -> string().
int_to_mini_roman(_Number) ->
    erlang:error(not_implemented).
