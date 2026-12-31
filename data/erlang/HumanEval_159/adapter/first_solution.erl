-module(solution).
-export([eat/3]).

-doc """
You're a hungry rabbit, and you have already eaten a certain number of carrots,
but now you need to eat more carrots to complete the day's meals.

Returns a tuple `{Total, Left}`, where `Total` is the total number of carrots
eaten after your meals, and `Left` is the number of carrots left after your
meals.

If there are not enough remaining carrots, you will eat all the remaining
carrots, but will still be hungry.

Arguments:

- `Number`: the number of carrots that you have already eaten.
- `Need`: the number of carrots that you need to eat.
- `Remaining`: the number of remaining carrots that exist in stock.

Constraints:

- `0 =< Number =< 1000`
- `0 =< Need =< 1000`
- `0 =< Remaining =< 1000`

Examples:

```
1> solution:eat(5, 6, 10).
{11,4}
2> solution:eat(4, 8, 9).
{12,1}
3> solution:eat(1, 10, 10).
{11,0}
4> solution:eat(2, 11, 5).
{7,0}
```

Have fun :)
""".
-spec eat(Number :: non_neg_integer(), Need :: non_neg_integer(), Remaining :: non_neg_integer()) ->
    {Total :: non_neg_integer(), Left :: non_neg_integer()}.
eat(Number, Need, Remaining) ->
    Eaten = min(Need, Remaining),
    {Number + Eaten, Remaining - Eaten}.
