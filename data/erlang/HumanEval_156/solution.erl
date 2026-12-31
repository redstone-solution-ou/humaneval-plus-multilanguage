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
int_to_mini_roman(Number) ->
    to_roman(Number, numerals()).

to_roman(0, _Numerals) ->
    "";
to_roman(N, [{Value, Symbol} | _] = Numerals) when N >= Value ->
    Symbol ++ to_roman(N - Value, Numerals);
to_roman(N, [_ | Rest]) ->
    to_roman(N, Rest).

numerals() ->
    [{1000, "m"}, {900, "cm"}, {500, "d"}, {400, "cd"},
     {100, "c"}, {90, "xc"}, {50, "l"}, {40, "xl"},
     {10, "x"}, {9, "ix"}, {5, "v"}, {4, "iv"}, {1, "i"}].
