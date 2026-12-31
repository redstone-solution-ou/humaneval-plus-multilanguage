-module(solution).
-export([string_sequence/1]).

%% @doc Return a string containing the space-delimited numbers
%% from 0 up to N, inclusive.
%%
%% Examples:
%%
%% 1> solution:string_sequence(0).
%% "0"
%% 2> solution:string_sequence(5).
%% "0 1 2 3 4 5"
-spec string_sequence(N :: non_neg_integer()) -> string().
string_sequence(N) ->
    lists:flatten(lists:join(" ", [integer_to_list(I) || I <- lists:seq(0, N)])).
