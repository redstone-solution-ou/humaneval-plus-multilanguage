-module(solution).
-export([x_or_y/3]).

%% @doc Returns the value of `X' if `N' is a prime number, and the value of
%% `Y' otherwise.
%%
%% Examples:
%%
%% ```
%% 1> solution:x_or_y(7, 34, 12).
%% 34
%% 2> solution:x_or_y(15, 8, 5).
%% 5
%% '''
-spec x_or_y(N :: integer(), X :: integer(), Y :: integer()) -> integer().
x_or_y(N, X, Y) ->
    case is_prime(N) of
        true -> X;
        false -> Y
    end.

-spec is_prime(integer()) -> boolean().
is_prime(N) when N < 2 -> false;
is_prime(N) -> has_no_divisor(N, 2).

-spec has_no_divisor(pos_integer(), pos_integer()) -> boolean().
has_no_divisor(N, D) when D * D > N -> true;
has_no_divisor(N, D) when N rem D =:= 0 -> false;
has_no_divisor(N, D) -> has_no_divisor(N, D + 1).
