-module(solution).
-export([choose_num/2]).

%% @doc Takes two positive integers X and Y and returns the biggest even
%% integer that is in the range [X, Y] inclusive. If there is no such
%% number, the function returns -1.
%%
%% Examples:
%%
%% ```
%% 1> solution:choose_num(12, 15).
%% 14
%% 2> solution:choose_num(13, 12).
%% -1
%% '''
-spec choose_num(X :: pos_integer(), Y :: pos_integer()) -> integer().
choose_num(X, Y) ->
    case Y - Y rem 2 of
        Even when Even >= X -> Even;
        _ -> -1
    end.
