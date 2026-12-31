-module(solution).
-export([bf/2]).

-define(PLANETS, ["Mercury", "Venus", "Earth", "Mars",
                  "Jupiter", "Saturn", "Uranus", "Neptune"]).

-doc """
There are eight planets in our solar system: the closest to the Sun is
Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
Neptune.

Write a function that takes two planet names as strings, `Planet1` and
`Planet2`. The function should return a list containing all planets whose
orbits are located between the orbit of `Planet1` and the orbit of `Planet2`,
sorted by the proximity to the Sun.

The function should return an empty list if `Planet1` or `Planet2` is not a
correct planet name.

Examples:

```erlang
1> solution:bf("Jupiter", "Neptune").
["Saturn","Uranus"]
2> solution:bf("Earth", "Mercury").
["Venus"]
3> solution:bf("Mercury", "Uranus").
["Venus","Earth","Mars","Jupiter","Saturn"]
```
""".
-spec bf(Planet1 :: string(), Planet2 :: string()) -> [string()].
bf(Planet1, Planet2) ->
    case {index_of(Planet1, ?PLANETS, 1), index_of(Planet2, ?PLANETS, 1)} of
        {I1, I2} when is_integer(I1), is_integer(I2), I1 =/= I2 ->
            Low = min(I1, I2),
            High = max(I1, I2),
            lists:sublist(?PLANETS, Low + 1, High - Low - 1);
        _ ->
            []
    end.

%% 1-based position of Name in the list, or not_found.
-spec index_of(string(), [string()], pos_integer()) -> pos_integer() | not_found.
index_of(_Name, [], _I) -> not_found;
index_of(Name, [Name | _], I) -> I;
index_of(Name, [_ | Rest], I) -> index_of(Name, Rest, I + 1).
