-module(solution).
-export([odd_count/1]).

-doc """
Given a list of strings, where each string consists of only digits, return a
list of strings.

Each element `i` of the output should be "the number of odd elements in the
string i of the input." where all the i's should be replaced by the number of
odd digits in the i'th string of the input.

```
1> solution:odd_count(["1234567"]).
["the number of odd elements 4n the str4ng 4 of the 4nput."]
2> solution:odd_count(["3", "11111111"]).
["the number of odd elements 1n the str1ng 1 of the 1nput.",
 "the number of odd elements 8n the str8ng 8 of the 8nput."]
```
""".
-spec odd_count(Lst :: [string()]) -> [string()].
odd_count(Lst) ->
    [describe(count_odd_digits(S)) || S <- Lst].

-spec count_odd_digits(string()) -> non_neg_integer().
count_odd_digits(S) ->
    length([D || D <- S, D >= $0, D =< $9, (D - $0) rem 2 =:= 1]).

-spec describe(non_neg_integer()) -> string().
describe(Count) ->
    N = integer_to_list(Count),
    lists:flatmap(
        fun($i) -> N;
           (Ch) -> [Ch]
        end,
        "the number of odd elements in the string i of the input."
    ).
