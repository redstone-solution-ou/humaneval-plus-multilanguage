-module(solution).

-export([count_upper/1]).

-doc """
Given a string `S`, returns the number of uppercase vowels
(`A`, `E`, `I`, `O`, `U`) at even indices. Indices start at 0.

For example:

```erlang
1> solution:count_upper("aBCdEf").
1
2> solution:count_upper("abcdefg").
0
3> solution:count_upper("dBBE").
0
```
""".
-spec count_upper(S :: string()) -> non_neg_integer().
count_upper(S) ->
    count_even(S, 0).

%% The head of the list is always at an even index of the original string.
count_even([], Count) ->
    Count;
count_even([C | Rest], Count) ->
    NewCount = case is_upper_vowel(C) of
        true -> Count + 1;
        false -> Count
    end,
    count_odd(Rest, NewCount).

%% The head of the list is always at an odd index, so it is skipped.
count_odd([], Count) ->
    Count;
count_odd([_ | Rest], Count) ->
    count_even(Rest, Count).

is_upper_vowel(C) ->
    lists:member(C, "AEIOU").
