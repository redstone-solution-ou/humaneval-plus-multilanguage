-module(solution).
-export([largest_divisor/1]).

%% @doc For a given number N (N >= 2), find the largest number that divides
%% N evenly, smaller than N.
%%
%% Examples:
%%
%% ```
%% 1> solution:largest_divisor(15).
%% 5
%% '''
-spec largest_divisor(N :: pos_integer()) -> pos_integer().
largest_divisor(N) when is_integer(N), N >= 2 ->
    N div smallest_factor(N, 2).

%% The smallest factor of N that is at least F, or N itself if N is prime.
-spec smallest_factor(pos_integer(), pos_integer()) -> pos_integer().
smallest_factor(N, F) when F * F > N -> N;
smallest_factor(N, F) when N rem F =:= 0 -> F;
smallest_factor(N, F) -> smallest_factor(N, F + 1).
