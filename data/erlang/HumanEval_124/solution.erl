-module(solution).
-export([valid_date/1]).

-doc """
Validates a date string: returns `true` if the date is valid, otherwise `false`.

The date is valid if all of the following rules are satisfied:

1. The date string is not empty.
2. The number of days is not less than 1 or higher than 31 for months
   1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
   than 30 for months 4, 6, 9, 11. The number of days is not less than 1 or
   higher than 29 for month 2.
3. The month is not less than 1 or higher than 12.
4. The date is in the format mm-dd-yyyy.

Examples:

```
1> solution:valid_date("03-11-2000").
true
2> solution:valid_date("15-01-2012").
false
3> solution:valid_date("04-0-2040").
false
4> solution:valid_date("06-04-2020").
true
5> solution:valid_date("06/04/2020").
false
```
""".
-spec valid_date(Date :: string()) -> boolean().
valid_date([M1, M2, $-, D1, D2, $-, Y1, Y2, Y3, Y4]) ->
    case lists:all(fun is_digit/1, [M1, M2, D1, D2, Y1, Y2, Y3, Y4]) of
        true ->
            Month = list_to_integer([M1, M2]),
            Day = list_to_integer([D1, D2]),
            Month >= 1 andalso Month =< 12 andalso
                Day >= 1 andalso Day =< max_day(Month);
        false ->
            false
    end;
valid_date(_Date) ->
    false.

-spec is_digit(char()) -> boolean().
is_digit(C) ->
    C >= $0 andalso C =< $9.

-spec max_day(1..12) -> 29..31.
max_day(2) -> 29;
max_day(Month) when Month =:= 4; Month =:= 6; Month =:= 9; Month =:= 11 -> 30;
max_day(_Month) -> 31.
