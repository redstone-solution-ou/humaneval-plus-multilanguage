-module(solution).
-export([simplify/2]).

%% @doc Simplifies the expression `X * N'.
%%
%% Returns `true' if `X * N' evaluates to a whole number and `false'
%% otherwise. Both `X' and `N' are string representations of a fraction, in
%% the format `<numerator>/<denominator>', where both the numerator and the
%% denominator are positive whole numbers.
%%
%% You can assume that `X' and `N' are valid fractions, and do not have zero
%% as denominator.
%%
%% Examples:
%%
%% ```
%% 1> solution:simplify("1/5", "5/1").
%% true
%% 2> solution:simplify("1/6", "2/1").
%% false
%% 3> solution:simplify("7/10", "10/2").
%% false
%% '''
-spec simplify(X :: string(), N :: string()) -> boolean().
simplify(X, N) ->
    {XNum, XDen} = parse_fraction(X),
    {NNum, NDen} = parse_fraction(N),
    (XNum * NNum) rem (XDen * NDen) =:= 0.

-spec parse_fraction(string()) -> {pos_integer(), pos_integer()}.
parse_fraction(Fraction) ->
    [Num, Den] = string:split(Fraction, "/"),
    {list_to_integer(Num), list_to_integer(Den)}.
