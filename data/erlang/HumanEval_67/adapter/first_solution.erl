-module(solution).
-export([fruit_distribution/2]).

%% @doc Returns the number of mango fruits in a basket.
%%
%% The basket contains apples, oranges and mango fruits. `S' is a string that
%% gives the number of apples and the number of oranges in the basket, and `N'
%% is the total number of fruits in the basket.
%%
%% Examples:
%%
%% ```
%% 1> solution:fruit_distribution("5 apples and 6 oranges", 19).
%% 8      % 19 - 5 - 6
%% 2> solution:fruit_distribution("0 apples and 1 oranges", 3).
%% 2      % 3 - 0 - 1
%% 3> solution:fruit_distribution("2 apples and 3 oranges", 100).
%% 95     % 100 - 2 - 3
%% 4> solution:fruit_distribution("100 apples and 1 oranges", 120).
%% 19     % 120 - 100 - 1
%% '''
-spec fruit_distribution(S :: string(), N :: integer()) -> integer().
fruit_distribution(S, N) ->
    Counts = [list_to_integer(Word) || Word <- string:lexemes(S, " "), is_number_word(Word)],
    N - lists:sum(Counts).

-spec is_number_word(string()) -> boolean().
is_number_word(Word) ->
    lists:all(fun(Ch) -> Ch >= $0 andalso Ch =< $9 end, Word).
