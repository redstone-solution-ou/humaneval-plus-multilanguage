-module(solution).
-export([closest_integer/1]).

%% @doc Takes a string that represents a number and returns the closest
%% integer to it. If the number is equidistant from two integers, round it
%% away from zero.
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
    %% The decimal text is read exactly, with integers only, so that a number
    %% with more digits than a double holds is still rounded correctly.
    {Sign, Unsigned} =
        case string:trim(Value) of
            [$- | Rest] -> {-1, Rest};
            [$+ | Rest] -> {1, Rest};
            Rest -> {1, Rest}
        end,
    {Mantissa, ExponentText} =
        lists:splitwith(fun(C) -> C =/= $e andalso C =/= $E end, Unsigned),
    Exponent =
        case ExponentText of
            [] -> 0;
            [_, $+ | Digits] -> list_to_integer(Digits);
            [_ | Digits] -> list_to_integer(Digits)
        end,
    {Whole, FractionText} = lists:splitwith(fun(C) -> C =/= $. end, Mantissa),
    Fraction =
        case FractionText of
            [] -> [];
            [$. | FractionDigits] -> FractionDigits
        end,
    Number =
        case Whole ++ Fraction of
            [] -> 0;
            AllDigits -> list_to_integer(AllDigits)
        end,
    %% The magnitude is Number / 10^Scale.
    Scale = length(Fraction) - Exponent,
    Magnitude =
        case Scale =< 0 of
            true ->
                Number * pow10(-Scale);
            false ->
                Power = pow10(Scale),
                Quotient = Number div Power,
                case 2 * (Number rem Power) >= Power of
                    true -> Quotient + 1;
                    false -> Quotient
                end
        end,
    Sign * Magnitude.

-spec pow10(non_neg_integer()) -> pos_integer().
pow10(0) -> 1;
pow10(N) -> 10 * pow10(N - 1).
