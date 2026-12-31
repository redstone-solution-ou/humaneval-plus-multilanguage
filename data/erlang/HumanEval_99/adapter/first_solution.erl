-module(solution).
-export([closest_integer/1]).

%% @doc Takes a string that represents a number and returns the closest
%% integer to it. If the number is equidistant from two integers, round it
%% away from zero.
%%
%% The number is read as a double-precision float, so for a number too large
%% to be represented exactly, the result is the integer value of the
%% nearest float.
%%
%% Examples:
%%
%% ```
%% 1> solution:closest_integer("10").
%% 10
%% 2> solution:closest_integer("15.3").
%% 15
%% '''
%%
%% Note:
%% Rounding away from zero means that if the given number is equidistant
%% from two integers, the one to return is the one that is the farthest
%% from zero. For example, `closest_integer("14.5")' returns `15' and
%% `closest_integer("-14.5")' returns `-15'.
-spec closest_integer(Value :: string()) -> integer().
closest_integer(Value) ->
    %% erlang:round/1 rounds halves away from zero.
    round(parse_float(string:trim(Value))).

%% list_to_float/1 needs digits on both sides of a decimal point, so the
%% missing parts are filled in first.
parse_float(Text) ->
    {Mantissa, Exponent} =
        lists:splitwith(fun(C) -> C =/= $e andalso C =/= $E end, Text),
    {Whole, Fraction} = lists:splitwith(fun(C) -> C =/= $. end, Mantissa),
    list_to_float(whole(Whole) ++ fraction(Fraction) ++ Exponent).

whole("") -> "0";
whole("-") -> "-0";
whole("+") -> "+0";
whole(Digits) -> Digits.

fraction("") -> ".0";
fraction(".") -> ".0";
fraction(Digits) -> Digits.
