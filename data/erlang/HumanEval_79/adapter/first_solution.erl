-module(solution).
-export([decimal_to_binary/1]).

%% @doc Converts a non-negative integer to binary format.
%%
%% Returns a string in which each character represents a binary digit,
%% `$0' or `$1'. The string has the extra characters "db" at the beginning
%% and at the end. They are there to help with the format.
%%
%% Examples:
%%
%% ```
%% 1> solution:decimal_to_binary(15).
%% "db1111db"
%% 2> solution:decimal_to_binary(32).
%% "db100000db"
%% '''
-spec decimal_to_binary(Decimal :: non_neg_integer()) -> string().
decimal_to_binary(Decimal) ->
    "db" ++ integer_to_list(Decimal, 2) ++ "db".
