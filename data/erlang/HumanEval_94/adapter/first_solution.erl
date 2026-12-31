-module(solution).
-export([skjkasdkd/1]).

-doc """
Finds the largest prime value in a list of integers and returns the sum of
its digits.

The list contains at least one prime.

Examples:

```
1> solution:skjkasdkd([0,3,2,1,3,5,7,4,5,5,5,2,181,32,4,32,3,2,32,324,4,3]).
10
2> solution:skjkasdkd([1,0,1,8,2,4597,2,1,3,40,1,2,1,2,4,2,5,1]).
25
3> solution:skjkasdkd([1,3,1,32,5107,34,83278,109,163,23,2323,32,30,1,9,3]).
13
4> solution:skjkasdkd([0,724,32,71,99,32,6,0,5,91,83,0,5,6]).
11
5> solution:skjkasdkd([0,81,12,3,1,21]).
3
6> solution:skjkasdkd([0,8,1,2,1,7]).
7
```
""".
-spec skjkasdkd(List :: [integer()]) -> non_neg_integer().
skjkasdkd(List) ->
    Descending = lists:reverse(lists:usort(List)),
    [Largest | _] = lists:dropwhile(fun(N) -> not is_prime(N) end, Descending),
    digit_sum(Largest, 0).

-spec is_prime(integer()) -> boolean().
is_prime(N) when N < 2 -> false;
is_prime(2) -> true;
is_prime(N) when N rem 2 =:= 0 -> false;
is_prime(N) -> has_no_odd_divisor(N, 3).

-spec has_no_odd_divisor(pos_integer(), pos_integer()) -> boolean().
has_no_odd_divisor(N, D) when D * D > N -> true;
has_no_odd_divisor(N, D) when N rem D =:= 0 -> false;
has_no_odd_divisor(N, D) -> has_no_odd_divisor(N, D + 2).

-spec digit_sum(non_neg_integer(), non_neg_integer()) -> non_neg_integer().
digit_sum(0, Sum) -> Sum;
digit_sum(N, Sum) -> digit_sum(N div 10, Sum + N rem 10).
