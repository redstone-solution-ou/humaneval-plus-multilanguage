-module(solution).
-export([make_a_pile/1]).

%% @doc Given a positive integer N, make a pile of N levels of stones.
%%
%% The first level has N stones.
%% The number of stones in the next level is:
%%   - the next odd number if N is odd.
%%   - the next even number if N is even.
%%
%% Return the number of stones in each level as a list, ordered from the
%% first level to the last: the I-th element (counting from 1) is the number
%% of stones in level I.
%%
%% Examples:
%%
%% 1> solution:make_a_pile(3).
%% [3,5,7]
-spec make_a_pile(N :: pos_integer()) -> [pos_integer()].
make_a_pile(N) ->
    [N + 2 * I || I <- lists:seq(0, N - 1)].
